' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper StoreFrontInterface StoreFrontData StringUtil StoreFront StoreFrontFactory Replace CommonSeps HashMap PageContext

Type StoreFrontHelper Extends TagHelper
    Field storeFrontInterface_StoreFrontHelper_t:StoreFrontInterface
    Field currentLocation_StoreFrontHelper:String
    Field currentHomeLocation_StoreFrontHelper:String
    

    Method jinit_StoreFrontHelper:StoreFrontHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Local storeName:String = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        If storeName <> Null Then
            Self.storeFrontInterface_StoreFrontHelper_t = StoreFrontFactory_S.getInstance(storeName)
            Self.currentLocation_StoreFrontHelper = New Replace.jinit_Replace(CommonSeps_S.getInstance().SPACE, "%20").all(Self.storeFrontInterface_StoreFrontHelper_t.getCurrentHostName() + Self.storeFrontInterface_StoreFrontHelper_t.getCurrentHostNamePath())
            Self.currentHomeLocation_StoreFrontHelper = New Replace.jinit_Replace(CommonSeps_S.getInstance().SPACE, "%20").all(Self.storeFrontInterface_StoreFrontHelper_t.getCurrentHomeHostName() + Self.storeFrontInterface_StoreFrontHelper_t.getCurrentHomeHostNamePath())
        Else
            Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
            Self.storeFrontInterface_StoreFrontHelper_t = New StoreFront.jinit_StoreFront()
            Self.currentLocation_StoreFrontHelper = stringUtil_l.EMPTY_STRING
            Self.currentHomeLocation_StoreFrontHelper = stringUtil_l.EMPTY_STRING
        End If
        Return Self
    End Method
    

    Method getCurrentLocation:String()
        Return Self.currentLocation_StoreFrontHelper
    End Method
    

    Method getCurrentHomeLocation:String()
        Return Self.currentHomeLocation_StoreFrontHelper
    End Method
End Type

Type StoreFrontHelper_S
    Global jinst:StoreFrontHelper_S

    Function jc:StoreFrontHelper_S()
        If jinst = Null Then
            jinst = New StoreFrontHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

