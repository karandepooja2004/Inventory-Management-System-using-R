library(RMySQL)
conn <- dbConnect(RMySQL :: MySQL(),
                  dbname = 'inventorymgmtsystem',
                  host = 'localhost',
                  port = 3306,
                  user = 'root',
                  password = ''
)

addItem <- function(){
  Item <- readline("ENTER THE NAME OF ITEM : ")
  Price <- as.numeric(readline("ENTER THE PRICE OF ITEM : "))
  Quantity <- as.numeric(readline("ENTER THE QUANTITY OF ITEM : "))
  query <- sprintf("INSERT INTO inventory1(Item, Price, Quantity) VALUES('%s', %d, %d)", Item, Price, Quantity)
  dbExecute(conn, query)
  cat("\nYOUR RECORD INSERTED SUCCESSFULLY !!\n")
}
removeItem <- function(){
  if(!is.null(item)){
    cat("\nRECORDS ARE NOT PRESENT..!!\n")
  }else{
    a <- readline("ENTER THE NAME OF ITEM WHICH YOU WANT TO REMOVE : ") 
    query <- sprintf("DELETE FROM inventory1 WHERE Item = '%s'", a)
    dbExecute(conn, query)
    cat("\nYOUR RECORD REMOVED SUCCESSFULLY !!\n")
  }
}
updateItem <- function(){
  if(!is.null(item)){
    cat("\nRECORDS ARE NOT PRESENT..!!\n")
  }else{
    a <- readline("ENTER THE NAME OF ITEM WHICH YOU WANT TO UPDATE : ")
    p <- as.numeric(readline("ENTER THE NEW PRICE OF ITEM : "))
    q <- as.numeric(readline("ENTER THE NEW QUANTITY OF ITEM : "))
    query <- sprintf("UPDATE inventory1 SET Price = %d, Quantity = %d WHERE Item = '%s'",p, q, a)
    dbExecute(conn, query)
    cat("\nYOUR RECORD UPDATED SUCCESSFULLY !!\n")
  }
}
searchItem <- function(){
  if(!is.null(item)){
    cat("\nRECORDS ARE NOT PRESENT..!!\n")
  }else{
    a <- readline("ENTER THE NAME OF ITEM WHICH YOU WANT TO SEARCH : ")
    query <- sprintf("SELECT * FROM inventory1 WHERE Item = '%s'", a)
    result <- dbGetQuery(conn, query)
    print(result)
    }
}
display <- function(){
  if(!is.null(item)){
    cT("\nRECORDS ARE NOT PRESENT..!!\n")
  }else{
    result <- dbGetQuery(conn, "SELECT * FROM inventory1")
    print(result)
  }
}

repeat{
  cat("\n*****************************************************************************\n
                      INVENTORY MANAGEMENT SYSTEM                         \n
*****************************************************************************\n\n
    ")
  cat("  1. INSERT AN ITEM.\n
      2. DELETE AN ITEM.\n
      3. UPDATE AN ITEM.\n
      4. SEARCH SPECIFIC ITEM\n
      5. SHOW THE STOCK.\n
      6. EXIT 
  \n@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
  
      \n")
  ch <- as.integer(readline("ENTER YOUR CHOICE WITHIN(1 TO 6) : "))
  switch (ch,
          "1" = addItem(),
          "2" = removeItem(),
          "3" = updateItem(),
          "4" = searchItem(),
          "5" = display(),
          "6" = break
  )
}
