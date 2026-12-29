workspace "lab8-Rogunovich-241-api" {
  preferences = {internal_docs: false}
}
---
table kilns_Rogunovich_241 {
  auth = false
  schema {
    int id
    text name
    int liters
    bool enabled
  }
  index = [{type: "primary", field: [{name: "id"}]}]
}
---
table clays_Rogunovich_241 {
  auth = false
  schema {
    int id
    text name
    decimal price
  }
  index = [{type: "primary", field: [{name: "id"}]}]
}
---
table batches_Rogunovich_241 {
  auth = false
  schema {
    int id
    text name filters=trim
    int kiln_id {
      table = "kilns_Rogunovich_241"
    }
    int clay_id {
      table = "clays_Rogunovich_241"
    }
    decimal weight
    enum status {
      values = ["planned", "active", "done"]
    }
    timestamp created_at?=now
  }
  index = [{type: "primary", field: [{name: "id"}]}]
}
---
api_group "lab8-Rogunovich-241-api" {
  canonical = "rg241"
}
---
query "batches_Rogunovich_241" verb=GET {
  api_group = "lab8-Rogunovich-241-api"
  input {
    text status? filters=trim
  }
  stack {
    db.query batches_Rogunovich_241 {
      where = $db.batches_Rogunovich_241.status ==? $input.status
      return = {type: "list"}
    } as $item
  }
  response = {status: "ok", data: $item}
}
---
query "batches_Rogunovich_241" verb=POST {
  api_group = "lab8-Rogunovich-241-api"
  input {
    
    text name filters=trim
    int kiln_id {
      table = "kilns_Rogunovich_241"
    }
    int clay_id {
      table = "clays_Rogunovich_241"
    }
    decimal weight
    enum status {
      values = ["planned", "active", "done"]
    }
  }
  stack {
    
    db.add batches_Rogunovich_241 {
      
      data = {
        name: $input.name
        kiln_id: $input.kiln_id
        clay_id: $input.clay_id
        weight: $input.weight
        status: $input.status
      }
    } as $saved
  }
  response = {status: "ok", data: $saved}
}
---
query "batches_Rogunovich_241/{id}" verb=GET {
  api_group = "lab8-Rogunovich-241-api"
  input {
    int id filters=min:1
  }
  stack {
    db.get batches_Rogunovich_241 {
      field_name = "id"
      field_value = $input.id
    } as $item
    precondition ($item != null) {
      error_type = "notfound"
      error = "Batch not found"
    }
  }
  response = {status: "ok", data: $item}
}
---
query "batches_Rogunovich_241/{id}" verb=PUT {
  api_group = "lab8-Rogunovich-241-api"
  input {
    int id filters=min:1
    text name filters=trim
    int kiln_id {
      table = "kilns_Rogunovich_241"
    }
    int clay_id {
      table = "clays_Rogunovich_241"
    }
    decimal weight
    enum status {
      values = ["planned", "active", "done"]
    }
  }
  stack {
    db.get batches_Rogunovich_241 {
      field_name = "id"
      field_value = $input.id
    } as $item
    precondition ($item != null) {
      error_type = "notfound"
      error = "Batch not found"
    }
    db.edit batches_Rogunovich_241 {
      field_name = "id"
      field_value = $input.id
      data = {
        name: $input.name
        kiln_id: $input.kiln_id
        clay_id: $input.clay_id
        weight: $input.weight
        status: $input.status
      }
    } as $saved
  }
  response = {status: "ok", data: $saved}
}
---
query "batches_Rogunovich_241/{id}" verb=DELETE {
  api_group = "lab8-Rogunovich-241-api"
  input {
    int id filters=min:1
  }
  stack {
    db.get batches_Rogunovich_241 {
      field_name = "id"
      field_value = $input.id
    } as $item
    precondition ($item != null) {
      error_type = "notfound"
      error = "Batch not found"
    }
    db.del batches_Rogunovich_241 {
      field_name = "id"
      field_value = $input.id
    }
  }
  response = {status: "ok", data: $item}
}