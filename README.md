**Problem**
\
RockSniffer 0.6.4 sometimes doesn't detect new song/s in Rocksmith 2014 cdlc folder. 

**Why?**
\
Don't know, but I know that changing cdlc folder check sum (doing any storage change)
will initialize scanning all songs, and in worst case will detect it from third time.

**Solution**
\
Simplest solution is to move empty.txt from cdlc folder to game folder and 
from game folder to cdlc folder with simple bash.sh script, and assign keyboard shortcut
to it. In my case ctrl/meta + *

1. Download and extract SONGINIT (zip or tar.gz) on Desktop or location
where you keep your scripts.

2. Cut-paste _SONGINIT.txt to game folder:
/home/user/.local/share/Steam/steamapps/common/Rocksmith2014/

3. Grant
\
chmod +x songinit_lite.sh

4. Edit songinit_lite.sh, just change user to your linux/admin username 2 times

5. Run script and run it everytime it doesn't detect a song/s.

6. (OPTIONAL ADDITIONAL) Script as a keyboard shortcut
On KDE plasma: Add shortcut keys to run script as manual song enumeration
Start -> Shortcuts -> + Add New -> Command or Script -> Choose. -> script.sh
(IN MY CASE) /home/user/Desktop/SONGINIT VER/songinit.sh

7. Bind keys Meta or Ctrl + another key and save it.
