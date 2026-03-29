create user usuario2@localhost identified by '321';

grant select, insert
on bdpendientes1.*
to usuario2@localhost;