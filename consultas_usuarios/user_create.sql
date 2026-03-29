show privileges;

create user usuario@localhost identified by '12345';

use mysql;

select user, host from user;