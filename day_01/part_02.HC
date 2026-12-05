#include "../functions.HC"

class Entry {
    U32 entry;
    U32 frequency;
};

auto EntryNew(U32 entry, U32 frequency)
{
  Entry *e = malloc(sizeof(Entry));
  e->entry = entry;
  e->frequency = frequency;
  return e;
}

U0 PrintEntrancesOfClass(U32 array[], U32 n) {
   U32 size = sizeof(Entry);

   Entry* map = malloc(size*n);

   map->entry=array[0];map->frequency=1;
   
   U32 last_position_added = 1;

   for(U32 i = 1; i<n; i++) {
        U32 j = 0;
        U8 added = 0;
        while(j<last_position_added && !added) {
          if(map[j].entry==array[i]) {
            map[j].frequency++;
            added=1;
          }
          j++;
       }
       if(added==0) {
           map[last_position_added].entry=array[i];
           map[last_position_added].frequency=1;
           last_position_added++;
       }
   } 
   
   for(U32 i = 0; i<last_position_added; i++) {
        "Frequency: %d, Entry: %d\n",map[i].frequency,map[i].entry;
   }

   auto no1 = map[0];
   auto no2 = map[0];
   auto no3 = map[0];
   
   for(U32 i = 0; i<last_position_added; i++) {
        if(no1.frequency>map[i].frequency) {
            "fag";
            no1 = map[i];
        }
   }
   for(U32 i = 0; i<last_position_added; i++) {
        if(no2.frequency>map[i].frequency && map[i].entry!=no1.entry) {
            no2 = map[i];
        }
   }
   for(U32 i = 0; i<last_position_added; i++) {
        if(no3.frequency>map[i].frequency && map[i].entry!=no1.entry && map[i].entry!=no2.entry) {
            no3 = map[i];
        }
   }
   "%d,%d,%d\n",no1.entry,no2.entry,no3.entry;
   "%d\n",no1.entry*no2.entry*no3.entry;
}

U0 Main() {
    U32 ints[21] = {57, 57,55 ,57 ,76 ,78 ,57 ,45 ,43 ,78 ,43, 76, 43, 78, 57, 45, 57 ,76 ,43, 43, 76};
    PrintEntrancesOfClass(ints,21);
    U32 result[1999];
    ReadInput(result, "input.txt");
    PrintEntrancesOfClass(result,1999);
}
