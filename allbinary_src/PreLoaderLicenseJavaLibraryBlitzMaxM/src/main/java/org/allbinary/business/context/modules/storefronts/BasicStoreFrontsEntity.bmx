' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefronts
' juses InitSql LogUtil UserDbInitInfo StdUtil HashMap StoreFrontData Exception LogConfigTypes LogConfigTypeFactory BasicStoreFront BasicStoreFrontInterface

Type BasicStoreFrontsEntity Extends InitSql
    Field logUtil_t:LogUtil
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicStoreFrontsEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "storefronts"
    End Method
    

    Method jinit_BasicStoreFrontsEntity:BasicStoreFrontsEntity()
        Self.jinit_InitSql(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_BasicStoreFrontsEntity()
        Self.setTable(Self.tableName)
        Return Self
    End Method
    

    Method getStoreFrontInterface:BasicStoreFrontInterface(name:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData_S.getInstance().NAME, name)
        Local storeHashMap:HashMap = Super.getRow(keysAndValues)
        If storeHashMap = Null Then
            Throw New Exception.jinit_Exception("No Such Store: " + name)
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
            Self.logUtil_t.putF("StoreFront: " + storeHashMap.toString(), Self, "getStore()")
        End If
        Return BasicStoreFrontInterface(New BasicStoreFront.jinit_BasicStoreFront(storeHashMap))
    End Method
End Type

Type BasicStoreFrontsEntity_S
    Global jinst:BasicStoreFrontsEntity_S

    Function jc:BasicStoreFrontsEntity_S()
        If jinst = Null Then
            jinst = New BasicStoreFrontsEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

