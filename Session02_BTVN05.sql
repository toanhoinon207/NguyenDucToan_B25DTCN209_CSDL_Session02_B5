-- KB1: Số dư âm do rút tiền quá số tiền còn lại
-- KB2: Giao dịch thiếu thông tin
-- KB3: 1 khách hàng tạo nhiều ví

create database shopeepay_mini;
use shopeepay_mini;

create table users(
	userId int primary key,
    fullName varchar(50) not null,
    email varchar(50) not null unique
);

create table wallets(
	walletId int primary key,
    userId int not null unique,
    balance decimal(10, 2) not null default 0 check (balance >=0),
    foreign key (userId) references users(userId)
);

create table transactions(
	transId int primary key,
    walletId int not null,
    transType varchar(20) not null,
    amount decimal(10, 2) not null check (amount > 0),
    createdAt date default (current_date),
    foreign key (walletId) references wallets(walletId)
);
