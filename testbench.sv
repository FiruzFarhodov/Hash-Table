module hashtable;
  int collision_count = 0;
  int lookups_performed = 0;
  int total_elements = 0;
  typedef struct{
    string name;
    int age;
  } lookup;
  
  lookup array[int][$];
  
  function int generate_hash(string key);  // GENERATE HASH
    int has_val = 0;
    foreach(key[i]) begin
      has_val = has_val + key[i];
    end
    return has_val % 10;
  endfunction
  
  function void insertion(string name, int new_age); // INSERTION
    int category = generate_hash(name);
    lookup new_entry;
    
    new_entry.name = name;
    new_entry.age = new_age;
    
    
    if(array.exists(category)) begin
      collision_count = collision_count + 1;
      foreach(array[category][i]) begin
        if(array[category][i].name == name) begin
          $display("The name %s already exists", name); // collison handling    
          return;
        end
      end
    end
    $display("The name %s is being added...", name);
    array[category].push_back(new_entry);
    total_elements = total_elements + 1;
  endfunction
  
  function void search(string name);  // SEARCH
    int category = generate_hash(name);
    lookups_performed = lookups_performed + 1; 
    if(array.exists(category)) begin
      foreach(array[category][i]) begin
        if(array[category][i].name == name) begin
          $display("The name %s exists and he is %0d years old", array[category][i].name, array[category][i].age);
        end
      end
    end
                 else
                   $display("Name does not exist");
    
    endfunction
  
  function void deletion(string name);  //DELETION
      int category = generate_hash(name);
    
    if(array.exists(category)) begin
      foreach(array[category][i]) begin
        if(array[category][i].name == name) begin
          $display("Deleting %s from bucket..", name);
          total_elements = total_elements - 1;
          array[category].delete(i);
        end
      end
    end
                 else
                   $display("Name does not exist");
    endfunction
    

	initial begin
      insertion("carl",20);
      insertion("alrc", 29);
      search("carl");
      //deletion("carl");
      $display("Lookups: %d | Collision counts: %d | total_elements: %d", lookups_performed, collision_count, total_elements); // 1,1,2
      #1
      $display(array); // carl,20 and alrc,29
    end
    
  
  
  
  
  
  
  
  
  
endmodule
