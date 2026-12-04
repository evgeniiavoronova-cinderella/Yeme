const API="api.php", MAX_PER_PRODUCT=20;
let products=[], cart=JSON.parse(localStorage.getItem("yume_cart")||"{}"), currentCategory="all", searchTerm="", currentUser=null;
const productsNode=document.querySelector("#products"), cartDialog=document.querySelector("#cart-dialog"), checkoutDialog=document.querySelector("#checkout-dialog");
const accountDialog=document.querySelector("#account-dialog"), authDialog=document.querySelector("#auth-dialog"), authMessage=document.querySelector("#auth-message"), authForm=document.querySelector("#auth-form");
let authMode="login";

function esc(v){return String(v??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));}
async function api(action,data=null){
  const options={method:data?"POST":"GET",headers:{}};
  if(data){options.headers["Content-Type"]="application/json";options.body=JSON.stringify(data);}
  const response=await fetch(`${API}?action=${encodeURIComponent(action)}`,options);
  const result=await response.json();
  if(!response.ok||result.ok===false) throw new Error(result.message||"Ошибка запроса.");
  return result;
}
function setMessage(selector,message){const el=document.querySelector(selector);if(el)el.textContent=message;}
function saveCart(){localStorage.setItem("yume_cart",JSON.stringify(cart));}
function renderProducts(filter=currentCategory){
  currentCategory=filter; productsNode.innerHTML="";
  const found=products.filter(p=>(filter==="all"||p.category===filter)&&(!searchTerm||p.name.toLowerCase().includes(searchTerm)||p.desc.toLowerCase().includes(searchTerm)));
  found.forEach(p=>{
    const card=document.createElement("article");card.className="product-card";
    const cls=p.category==="rolls"?" roll-art":p.category==="hot"?" hot-art":p.category==="sets"?" set-art":"";
    card.innerHTML=`<div class="product-art${cls}"><img class="food-photo" src="${esc(p.img)}" alt="${esc(p.name)}" onerror="this.src='assets/sushi.jpg'"></div>
      <div class="product-info"><h3>${esc(p.name)}</h3><p>${esc(p.desc)}</p><div class="product-bottom">
      <span class="price">${Number(p.price).toLocaleString("ru-RU")} ₽</span><button class="add-button" data-id="${p.id}">В корзину</button></div></div>`;
    productsNode.append(card);
  });
  if(!found.length)productsNode.innerHTML='<p class="empty-search">В базе пока нет блюд для этой категории.</p>';
}
function updateCart(){
  saveCart();document.querySelector("#cart-count").textContent=Object.values(cart).reduce((a,b)=>a+b,0);
  const node=document.querySelector("#cart-items");node.innerHTML="";let total=0;
  Object.entries(cart).forEach(([id,qty])=>{
    const p=products.find(x=>x.id===Number(id));if(!p)return;total+=p.price*qty;
    const row=document.createElement("div");row.className="cart-row";
    row.innerHTML=`<div><strong>${esc(p.name)}</strong><br><small>${p.price.toLocaleString("ru-RU")} ₽</small></div>
      <div class="quantity-controls"><button data-action="minus" data-id="${id}">−</button><span>${qty}</span><button data-action="plus" data-id="${id}">+</button></div>`;
    node.append(row);
  });
  document.querySelector("#cart-total").textContent=total.toLocaleString("ru-RU")+" ₽";
}
async function loadUser(){const r=await api("me");currentUser=r.user;return currentUser;}
function setAuthMode(mode){
  authMode=mode;document.querySelector("#auth-title").textContent=mode==="login"?"Вход":"Регистрация";
  document.querySelector("#auth-submit").textContent=mode==="login"?"Войти":"Создать аккаунт";
  document.querySelector("#auth-name").hidden=mode==="login";document.querySelector("#auth-name").required=mode==="register";
  document.querySelector("#login-tab").classList.toggle("active",mode==="login");
  document.querySelector("#register-tab").classList.toggle("active",mode==="register");authMessage.textContent="";
}
async function renderAccount(){
  const content=document.querySelector("#account-content");
  try{
    await loadUser();
    if(!currentUser){setAuthMode("login");authDialog.showModal();return;}
    const r=await api("orders");
    const html=r.orders.length?r.orders.map(o=>`<div class="account-order"><strong>Заказ №${o.id}</strong><br>
      <small>${esc(o.status)} · ${esc(o.address)}</small><ul>${o.items.map(i=>`<li>${esc(i.name)} — ${i.qty} × ${i.price.toLocaleString("ru-RU")} ₽</li>`).join("")}</ul>
      <strong>Сумма: ${o.total.toLocaleString("ru-RU")} ₽</strong></div>`).join(""):"<p>У вас пока нет заказов.</p>";
    content.innerHTML=`<div class="account-profile"><strong>${esc(currentUser.name)}</strong><br><small>${esc(currentUser.email)}</small></div><h3>История заказов</h3>${html}<button class="logout-button" id="logout">Выйти</button>`;
    content.querySelector("#logout").addEventListener("click",async()=>{try{await api("logout",{});currentUser=null;accountDialog.close();}catch(e){alert(e.message);}});
    accountDialog.showModal();
  }catch(e){content.innerHTML=`<p>${esc(e.message)}</p>`;accountDialog.showModal();}
}

document.querySelector("#categories").addEventListener("click",e=>{
  const b=e.target.closest(".category");if(!b)return;
  document.querySelectorAll(".category").forEach(x=>x.classList.remove("active"));b.classList.add("active");renderProducts(b.dataset.category);
});
document.querySelector("#menu-search").addEventListener("input",e=>{searchTerm=e.target.value.trim().toLowerCase();renderProducts(currentCategory);});
productsNode.addEventListener("click",e=>{
  const b=e.target.closest(".add-button");if(!b)return;const id=b.dataset.id;
  if((cart[id]||0)>=MAX_PER_PRODUCT){setMessage("#cart-message",`Максимум ${MAX_PER_PRODUCT} единиц одного блюда.`);return;}
  cart[id]=(cart[id]||0)+1;setMessage("#cart-message","");updateCart();
});
document.querySelector("#open-cart").addEventListener("click",()=>{updateCart();cartDialog.showModal();});
document.querySelector(".close-cart").addEventListener("click",()=>cartDialog.close());
document.querySelector("#cart-items").addEventListener("click",e=>{
  const b=e.target.closest("button");if(!b)return;const id=b.dataset.id;
  if(b.dataset.action==="plus"){if((cart[id]||0)>=MAX_PER_PRODUCT)return;cart[id]=(cart[id]||0)+1;}
  if(b.dataset.action==="minus"){cart[id]=(cart[id]||0)-1;if(cart[id]<=0)delete cart[id];}
  updateCart();
});
document.querySelector("#checkout").addEventListener("click",()=>{
  if(!Object.keys(cart).length){setMessage("#cart-message","Корзина пока пуста.");return;}
  cartDialog.close();setMessage("#checkout-message","");checkoutDialog.showModal();
});
document.querySelector(".close-checkout").addEventListener("click",()=>checkoutDialog.close());

document.querySelector("#checkout-form").addEventListener("submit",async e=>{
  e.preventDefault();const f=new FormData(e.target),phone=String(f.get("phone")||"").trim();
  if(phone.replace(/\D/g,"").length<7){setMessage("#checkout-message","Пожалуйста, укажите корректный телефон.");return;}
  try{await loadUser();}catch(_){}
  if(!currentUser){checkoutDialog.close();setAuthMode("login");authMessage.textContent="Для оформления заказа сначала войдите в личный кабинет.";authDialog.showModal();return;}
  const items=Object.entries(cart).map(([id,qty])=>({id:Number(id),qty}));
  try{
    const r=await api("checkout",{name:String(f.get("name")||"").trim(),phone,address:String(f.get("address")||"").trim(),items});
    setMessage("#checkout-message","Заказ оформлен, благодарим!");
    cart={};updateCart();e.target.reset();
  }catch(error){setMessage("#checkout-message",error.message);}
});
document.querySelector("#contact-form").addEventListener("submit",e=>{
  e.preventDefault();const d=new FormData(e.target),phone=String(d.get("phone")||"");
  if(phone.replace(/\D/g,"").length<7){e.target.querySelector(".form-message").textContent="Укажите корректный телефон.";return;}
  e.target.querySelector(".form-message").textContent="Спасибо! Сообщение принято.";e.target.reset();
});
document.querySelector(".menu-toggle").addEventListener("click",()=>{
  const nav=document.querySelector(".navigation");nav.classList.toggle("open");
  document.querySelector(".menu-toggle").setAttribute("aria-expanded",nav.classList.contains("open"));
});
document.querySelectorAll(".navigation a").forEach(a=>a.addEventListener("click",()=>document.querySelector(".navigation").classList.remove("open")));
document.querySelector("[data-set-filter]").addEventListener("click",()=>{
  document.querySelectorAll(".category").forEach(x=>x.classList.remove("active"));
  document.querySelector('[data-category="sets"]').classList.add("active");renderProducts("sets");
});
document.querySelector("#open-account").addEventListener("click",renderAccount);
document.querySelector(".close-account").addEventListener("click",()=>accountDialog.close());
document.querySelector(".close-auth").addEventListener("click",()=>authDialog.close());
document.querySelector("#login-tab").addEventListener("click",()=>setAuthMode("login"));
document.querySelector("#register-tab").addEventListener("click",()=>setAuthMode("register"));
authForm.addEventListener("submit",async e=>{
  e.preventDefault();const d=new FormData(authForm);
  const payload={name:String(d.get("name")||"").trim(),email:String(d.get("email")||"").trim(),password:String(d.get("password")||"")};
  try{const r=await api(authMode==="register"?"register":"login",payload);currentUser=r.user;authForm.reset();authDialog.close();await renderAccount();}
  catch(error){authMessage.textContent=error.message;}
});
(async()=>{
  try{const r=await api("menu");products=r.products;renderProducts();updateCart();await loadUser();}
  catch(error){productsNode.innerHTML=`<p class="empty-search">Не удалось загрузить меню из базы данных: ${esc(error.message)}</p>`;}
})();
