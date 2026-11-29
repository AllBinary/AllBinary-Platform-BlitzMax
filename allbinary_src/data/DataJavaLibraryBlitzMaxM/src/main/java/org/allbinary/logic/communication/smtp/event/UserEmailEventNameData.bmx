' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event
' juses StdUtil HashMap OrderHistoryData Exception

Type UserEmailEventNameData Extends JObject
    Field eventNameId_UserEmailEventNameData:Int
    Field eventHandlerName_UserEmailEventNameData:String
    

    Method jinit_UserEmailEventNameData:UserEmailEventNameData(eventHandlerName:String)
        Self.eventHandlerName_UserEmailEventNameData = eventHandlerName
        Self.initNextId()
        UserEmailEventNameData_S.jc().userNameEvenNameHashMap.put(Self.eventHandlerName_UserEmailEventNameData, Self)
        Return Self
    End Method
    

    Method initNextId()
        Self.eventNameId_UserEmailEventNameData = UserEmailEventNameData_S.jc().nextId
        UserEmailEventNameData_S.jc().nextId :+ 1
    End Method
    

    Method isEvent:Int(userEmailEventNameString:String)
        Return UserEmailEventNameData_S.jc().userNameEvenNameHashMap.containsKey(userEmailEventNameString)
    End Method
    

    Method toString:String()
        Return Self.eventHandlerName_UserEmailEventNameData
    End Method
End Type

Type UserEmailEventNameData_S
    Global jinst:UserEmailEventNameData_S
    Field userNameEvenNameHashMap:HashMap
    Field nextId:Int
    Field INSTALLER:UserEmailEventNameData
    Field EXCEPTION:UserEmailEventNameData
    Field LOGGEDEXCEPTION:UserEmailEventNameData
    Field ERROR:UserEmailEventNameData
    Field OUTOFMEMORY:UserEmailEventNameData
    Field ADMINGENERATINGSTATICPAGES:UserEmailEventNameData
    Field STOREERROROCCURRED:UserEmailEventNameData
    Field STOREOUTOFMEMORY:UserEmailEventNameData
    Field STORECREATED:UserEmailEventNameData
    Field STOREOPENED:UserEmailEventNameData
    Field STORECLOSED:UserEmailEventNameData
    Field STOREGENERATINGSTATICPAGES:UserEmailEventNameData
    Field PRODUCTISOUT:UserEmailEventNameData
    Field PRODUCTISAVAILABLE:UserEmailEventNameData
    Field PRODUCTISOLD:UserEmailEventNameData
    Field PRODUCTISONSALE:UserEmailEventNameData
    Field PRODUCTSALEISOVER:UserEmailEventNameData
    Field ORDERPREPROCESSING:UserEmailEventNameData
    Field ORDERPROCESSING:UserEmailEventNameData
    Field ORDERCANCELLED:UserEmailEventNameData
    Field ORDERPARTIALLYSHIPPED:UserEmailEventNameData
    Field ORDERSHIPPED:UserEmailEventNameData
    Field QUOTEREQUEST:UserEmailEventNameData
    Field NEWPASSWORD:UserEmailEventNameData

    Function jc:UserEmailEventNameData_S()
        If jinst = Null Then
            jinst = New UserEmailEventNameData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.userNameEvenNameHashMap = StdUtil_S.getInstance().createHashMap()
        Self.nextId = 0
        Self.INSTALLER = New UserEmailEventNameData.jinit_UserEmailEventNameData("Installer")
        Self.EXCEPTION = New UserEmailEventNameData.jinit_UserEmailEventNameData("Exception")
        Self.LOGGEDEXCEPTION = New UserEmailEventNameData.jinit_UserEmailEventNameData("Logged Exception")
        Self.ERROR = New UserEmailEventNameData.jinit_UserEmailEventNameData("Error")
        Self.OUTOFMEMORY = New UserEmailEventNameData.jinit_UserEmailEventNameData("Out Of Memory Error")
        Self.ADMINGENERATINGSTATICPAGES = New UserEmailEventNameData.jinit_UserEmailEventNameData("Admin Generating Static Pages")
        Self.STOREERROROCCURRED = New UserEmailEventNameData.jinit_UserEmailEventNameData("Store Error Occurred")
        Self.STOREOUTOFMEMORY = New UserEmailEventNameData.jinit_UserEmailEventNameData("Store Out Of Memory Error")
        Self.STORECREATED = New UserEmailEventNameData.jinit_UserEmailEventNameData("Store Created")
        Self.STOREOPENED = New UserEmailEventNameData.jinit_UserEmailEventNameData("Store Opened")
        Self.STORECLOSED = New UserEmailEventNameData.jinit_UserEmailEventNameData("Store Closed")
        Self.STOREGENERATINGSTATICPAGES = New UserEmailEventNameData.jinit_UserEmailEventNameData("Store Generating Static Pages")
        Self.PRODUCTISOUT = New UserEmailEventNameData.jinit_UserEmailEventNameData("Product Is Out")
        Self.PRODUCTISAVAILABLE = New UserEmailEventNameData.jinit_UserEmailEventNameData("Product Is Available")
        Self.PRODUCTISOLD = New UserEmailEventNameData.jinit_UserEmailEventNameData("Product Is Old")
        Self.PRODUCTISONSALE = New UserEmailEventNameData.jinit_UserEmailEventNameData("Product Is On Sale")
        Self.PRODUCTSALEISOVER = New UserEmailEventNameData.jinit_UserEmailEventNameData("Product Sale Is Over")
        Self.ORDERPREPROCESSING = New UserEmailEventNameData.jinit_UserEmailEventNameData(OrderHistoryData_S.jc().PREPROCESSING)
        Self.ORDERPROCESSING = New UserEmailEventNameData.jinit_UserEmailEventNameData(OrderHistoryData_S.jc().PROCESSING)
        Self.ORDERCANCELLED = New UserEmailEventNameData.jinit_UserEmailEventNameData(OrderHistoryData_S.jc().CANCELLED)
        Self.ORDERPARTIALLYSHIPPED = New UserEmailEventNameData.jinit_UserEmailEventNameData(OrderHistoryData_S.jc().PARTIALLYSHIPPED)
        Self.ORDERSHIPPED = New UserEmailEventNameData.jinit_UserEmailEventNameData(OrderHistoryData_S.jc().SHIPPED)
        Self.QUOTEREQUEST = New UserEmailEventNameData.jinit_UserEmailEventNameData("Quote Request")
        Self.NEWPASSWORD = New UserEmailEventNameData.jinit_UserEmailEventNameData("New Password")
    End Method
    

    Function getInstance:UserEmailEventNameData(userEmailEventNameString:String)
        Local userEmailEventNameData_l:UserEmailEventNameData = UserEmailEventNameData(UserEmailEventNameData_S.jc().userNameEvenNameHashMap.get(userEmailEventNameString))
        If userEmailEventNameData_l = Null Then
            Throw New Exception.jinit_Exception()
        Else
            Return userEmailEventNameData_l
        End If
        Return Null
    End Function
End Type

