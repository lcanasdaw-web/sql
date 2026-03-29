grant select, insert
on bdpendientes1.*
to usuario2@localhost;

show grants for usuario2@localhost;

revoke select 
on bdpendientes1.*
from usuario2@localhost;

flush privileges;