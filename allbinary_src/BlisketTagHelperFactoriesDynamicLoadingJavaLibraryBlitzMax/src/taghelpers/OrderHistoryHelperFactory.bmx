' Generated Code Do Not Modify
' package taghelpers
' juses HelperFactory HashMap PageContext LicensingException

Type OrderHistoryHelperFactory Extends JObject
    

    Method jinit_OrderHistoryHelperFactory:OrderHistoryHelperFactory()
        Return Self
    End Method
End Type

Type OrderHistoryHelperFactory_S
    Global jinst:OrderHistoryHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:OrderHistoryHelperFactory_S()
        If jinst = Null Then
            jinst = New OrderHistoryHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "taghelpers.OrderHistoryHelper"
        Self.FACTORYNAME = "taghelpers.OrderHistoryHelperFactory"
    End Method
    

    Function getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(OrderHistoryHelperFactory_S.jc().FACTORYNAME, OrderHistoryHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Function
End Type

