use mysql;

create user luiscc@localhost identified by '1234';

grant update, delete
on bdpendientes1.*
to luiscc@localhost;

select user, host from user;

show grants for luiscc@localhost;