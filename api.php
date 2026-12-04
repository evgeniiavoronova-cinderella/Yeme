<?php
session_start();
header('Content-Type: application/json; charset=utf-8');
require_once __DIR__ . '/db.php';

function out($data, $status=200) {
    http_response_code($status);
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}
function inputData() {
    $v = json_decode(file_get_contents('php://input'), true);
    return is_array($v) ? $v : [];
}
function conn() {
    static $c = null;
    if (!$c) { $d = new Database(); $c = $d->connection; }
    return $c;
}
function signedUser() {
    if (empty($_SESSION['user'])) out(['ok'=>false,'message'=>'Сначала войдите в личный кабинет.'],401);
    return $_SESSION['user'];
}
function slugCategory($name) {
    $n = mb_strtolower((string)$name, 'UTF-8');
    if (mb_strpos($n,'рол') !== false) return 'rolls';
    if (mb_strpos($n,'сет') !== false) return 'sets';
    if (mb_strpos($n,'напит') !== false || mb_strpos($n,'чай') !== false || mb_strpos($n,'лимонад') !== false || mb_strpos($n,'матча') !== false || mb_strpos($n,'морс') !== false) return 'drinks';
    if (mb_strpos($n,'гор') !== false || mb_strpos($n,'основ') !== false) return 'hot';
    return 'other';
}
function imageFor($name) {
    $n = mb_strtolower((string)$name, 'UTF-8');
    if (mb_strpos($n,'филадельфия') !== false) return 'assets/roll1.jpg';
    if (mb_strpos($n,'канада') !== false) return 'assets/roll2.jpg';
    if (mb_strpos($n,'калифорния') !== false) return 'assets/roll3.jpg';
    if (mb_strpos($n,'запечённый ролл') !== false || mb_strpos($n,'запеченный ролл') !== false) return 'assets/roll4.jpg';
    if (mb_strpos($n,'императорский') !== false) return 'assets/roll5.jpg';

    if (mb_strpos($n,'классика на двоих') !== false) return 'assets/set1.jpg';
    if (mb_strpos($n,'тёплый вечер') !== false || mb_strpos($n,'теплый вечер') !== false) return 'assets/set2.jpg';
    if (mb_strpos($n,'лосось и угорь') !== false) return 'assets/set3.jpg';
    if (mb_strpos($n,'большая компания') !== false) return 'assets/set4.jpg';
    if (mb_strpos($n,'дегустация хоккайдо') !== false) return 'assets/set5.jpg';

    if (mb_strpos($n,'удон') !== false) return 'assets/hot_udon.jpg';
    if (mb_strpos($n,'тяхан') !== false || mb_strpos($n,'тях') !== false) return 'assets/hot_tahan.jpg';
    if (mb_strpos($n,'лосось терияки') !== false) return 'assets/hot_salmon.jpg';
    if (mb_strpos($n,'гёдза') !== false || mb_strpos($n,'гедза') !== false) return 'assets/hot_gyoza.jpg';
    if (mb_strpos($n,'треска') !== false) return 'assets/hot_cod.jpg';

    if (mb_strpos($n,'манго') !== false || mb_strpos($n,'маракуйя') !== false) return 'assets/drink1.jpg';
    if (mb_strpos($n,'облепих') !== false) return 'assets/drink2.jpg';
    if (mb_strpos($n,'персик') !== false) return 'assets/drink3.jpg';
    if (mb_strpos($n,'морс') !== false || mb_strpos($n,'смородин') !== false) return 'assets/drink4.jpg';
    if (mb_strpos($n,'матча') !== false || mb_strpos($n,'юдзу') !== false) return 'assets/drink5.jpg';

    return 'assets/sushi.jpg';
}

try {
    $db = conn();
    $action = $_GET['action'] ?? '';

    if ($action === 'menu') {
        $q = $db->query("SELECT d.ID_Dishes,d.Name,d.Description,d.Price,c.Name AS Category_Name
                         FROM Dishes d LEFT JOIN Category c ON c.ID_Category=d.ID_Category
                         ORDER BY d.ID_Category,d.ID_Dishes");
        $products = [];
        while ($r = $q->fetch_assoc()) $products[] = [
            'id'=>(int)$r['ID_Dishes'],'name'=>$r['Name'],'desc'=>$r['Description'] ?? '',
            'price'=>(float)$r['Price'],'category'=>slugCategory($r['Category_Name'] ?? ''),
            'img'=>imageFor($r['Name'])
        ];
        out(['ok'=>true,'products'=>$products]);
    }

    if ($action === 'me') out(['ok'=>true,'user'=>$_SESSION['user'] ?? null]);

    if ($action === 'register' && $_SERVER['REQUEST_METHOD']==='POST') {
        $v=inputData(); $name=trim($v['name']??''); $email=mb_strtolower(trim($v['email']??''),'UTF-8');
        $pass=(string)($v['password']??'');
        if (!$name || !filter_var($email,FILTER_VALIDATE_EMAIL) || strlen($pass)<4)
            out(['ok'=>false,'message'=>'Проверьте имя, email и пароль (не менее 4 символов).'],422);
        $s=$db->prepare("SELECT ID_Users FROM Users WHERE Email=?"); $s->bind_param('s',$email); $s->execute();
        if ($s->get_result()->num_rows) out(['ok'=>false,'message'=>'Этот email уже зарегистрирован.'],409);
        $rr=$db->query("SELECT ID_Access_rights FROM access_rights ORDER BY ID_Access_rights LIMIT 1")->fetch_assoc();
        if (!$rr) out(['ok'=>false,'message'=>'В access_rights нет записи для нового пользователя.'],500);
        $role=(int)$rr['ID_Access_rights']; $phone=''; $hash=password_hash($pass,PASSWORD_DEFAULT);
        $s=$db->prepare("INSERT INTO Users (ID_Access_rights,Phone,Password,Name,Email) VALUES (?,?,?,?,?)");
        $s->bind_param('issss',$role,$phone,$hash,$name,$email); $s->execute();
        $_SESSION['user']=['id'=>$db->insert_id,'name'=>$name,'email'=>$email];
        out(['ok'=>true,'user'=>$_SESSION['user']]);
    }

    if ($action === 'login' && $_SERVER['REQUEST_METHOD']==='POST') {
        $v=inputData(); $email=mb_strtolower(trim($v['email']??''),'UTF-8'); $pass=(string)($v['password']??'');
        $s=$db->prepare("SELECT ID_Users,Name,Email,Password FROM Users WHERE Email=? LIMIT 1");
        $s->bind_param('s',$email); $s->execute(); $u=$s->get_result()->fetch_assoc();
        $valid=$u && (password_verify($pass,$u['Password']) || hash_equals((string)$u['Password'],$pass));
        if (!$valid) out(['ok'=>false,'message'=>'Неверный email или пароль.'],401);
        if (!password_verify($pass,$u['Password'])) {
            $hash=password_hash($pass,PASSWORD_DEFAULT); $up=$db->prepare("UPDATE Users SET Password=? WHERE ID_Users=?");
            $up->bind_param('si',$hash,$u['ID_Users']); $up->execute();
        }
        $_SESSION['user']=['id'=>(int)$u['ID_Users'],'name'=>$u['Name']??'Пользователь','email'=>$u['Email']];
        out(['ok'=>true,'user'=>$_SESSION['user']]);
    }

    if ($action === 'logout' && $_SERVER['REQUEST_METHOD']==='POST') {
        $_SESSION=[]; session_destroy(); out(['ok'=>true]);
    }

    if ($action === 'checkout' && $_SERVER['REQUEST_METHOD']==='POST') {
        $user=signedUser(); $v=inputData(); $address=trim($v['address']??''); $phone=trim($v['phone']??'');
        $items=$v['items']??[];
        if (!$address || strlen(preg_replace('/\D/','',$phone))<7 || !$items)
            out(['ok'=>false,'message'=>'Заполните телефон, адрес и добавьте блюда в корзину.'],422);
        $db->begin_transaction();
        try {
            $valid=[]; $total=0;
            foreach ($items as $item) {
                $dish=(int)($item['id']??0); $qty=(int)($item['qty']??0);
                if ($dish<1 || $qty<1 || $qty>20) throw new Exception('Некорректное количество блюда.');
                $s=$db->prepare("SELECT ID_Dishes,Price FROM Dishes WHERE ID_Dishes=?");
                $s->bind_param('i',$dish); $s->execute(); $d=$s->get_result()->fetch_assoc();
                if (!$d) throw new Exception('Одно из блюд не найдено в меню.');
                $price=(float)$d['Price']; $valid[]=['id'=>$dish,'qty'=>$qty,'price'=>$price]; $total += $price*$qty;
            }
            $cartIds=[]; $ci=$db->prepare("INSERT INTO shopping_cart (ID_Users,ID_Dishes,Count) VALUES (?,?,?)");
            foreach ($valid as $it) {
                $uid=(int)$user['id']; $dish=$it['id']; $qty=$it['qty'];
                $ci->bind_param('iii',$uid,$dish,$qty); $ci->execute(); $cartIds[]=$db->insert_id;
            }
            $firstCart=(int)$cartIds[0]; $status='Принят'; $uid=(int)$user['id'];
            $oi=$db->prepare("INSERT INTO `order` (ID_Users,ID_Personal,ID_Shopping_cart,Overriden_address,Order_status,Total_amount) VALUES (?,NULL,?,?,?,?)");
            $oi->bind_param('iissd',$uid,$firstCart,$address,$status,$total); $oi->execute(); $orderId=$db->insert_id;
            $li=$db->prepare("INSERT INTO order_items (ID_Order,ID_Dishes,Quantity,Unit_price) VALUES (?,?,?,?)");
            foreach ($valid as $it) { $dish=$it['id']; $qty=$it['qty']; $price=$it['price']; $li->bind_param('iiid',$orderId,$dish,$qty,$price); $li->execute(); }
            $db->commit(); out(['ok'=>true,'orderId'=>$orderId,'total'=>$total]);
        } catch (Throwable $e) { $db->rollback(); throw $e; }
    }

    if ($action === 'orders') {
        $u=signedUser(); $uid=(int)$u['id'];
        $s=$db->prepare("SELECT o.ID_Order,o.Order_status,o.Overriden_address,o.Total_amount,
                         oi.Quantity,oi.Unit_price,d.Name AS Dish_Name
                         FROM `order` o LEFT JOIN order_items oi ON oi.ID_Order=o.ID_Order
                         LEFT JOIN Dishes d ON d.ID_Dishes=oi.ID_Dishes
                         WHERE o.ID_Users=? ORDER BY o.ID_Order DESC");
        $s->bind_param('i',$uid); $s->execute(); $rows=$s->get_result()->fetch_all(MYSQLI_ASSOC); $orders=[];
        foreach ($rows as $r) {
            $id=(int)$r['ID_Order'];
            if (!isset($orders[$id])) $orders[$id]=['id'=>$id,'status'=>$r['Order_status'],'address'=>$r['Overriden_address'],'total'=>(float)$r['Total_amount'],'items'=>[]];
            if ($r['Dish_Name']!==null) $orders[$id]['items'][]=['name'=>$r['Dish_Name'],'qty'=>(int)$r['Quantity'],'price'=>(float)$r['Unit_price']];
        }
        out(['ok'=>true,'orders'=>array_values($orders)]);
    }
    out(['ok'=>false,'message'=>'Неизвестное действие API.'],404);
} catch (Throwable $e) {
    out(['ok'=>false,'message'=>'Ошибка сервера: '.$e->getMessage()],500);
}
