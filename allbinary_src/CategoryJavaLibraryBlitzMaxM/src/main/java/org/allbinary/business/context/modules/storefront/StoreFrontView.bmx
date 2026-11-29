' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses DomNodeInterface LogUtil StoreFrontInterface LogConfigTypes LogConfigTypeFactory CommonStrings HashMap StoreFrontData BasketData ModDomHelper Node Document Exception

Type StoreFrontView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field storeFrontInterface_StoreFrontView_t:StoreFrontInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontView:StoreFrontView(storeFrontInterface_l:StoreFrontInterface)
        Self.jfields_StoreFrontView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF("Constructing: StoreFrontView for: " + storeFrontInterface_l.getName(), Self, commonStrings_l.GET_INSTANCE)
        End If
        Self.storeFrontInterface_StoreFrontView_t = storeFrontInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.storeFrontInterface_StoreFrontView_t.toHashMap()
        Local storeFrontData_l:StoreFrontData = StoreFrontData_S.getInstance()
        hashMap_l.put(storeFrontData_l.CURRENTHOMEHOSTNAME, Self.storeFrontInterface_StoreFrontView_t.getCurrentHomeHostName())
        hashMap_l.put(storeFrontData_l.CURRENTHOMEHOSTNAMEPATH, Self.storeFrontInterface_StoreFrontView_t.getCurrentHomeHostNamePath())
        hashMap_l.put(storeFrontData_l.CURRENTHOSTNAME, Self.storeFrontInterface_StoreFrontView_t.getCurrentHostName())
        hashMap_l.put(storeFrontData_l.CURRENTHOSTNAMEPATH, Self.storeFrontInterface_StoreFrontView_t.getCurrentHostNamePath())
        hashMap_l.put(BasketData_S.jc().NAME, Self.storeFrontInterface_StoreFrontView_t.getBasketName())
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, storeFrontData_l.NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type StoreFrontView_S
    Global jinst:StoreFrontView_S

    Function jc:StoreFrontView_S()
        If jinst = Null Then
            jinst = New StoreFrontView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

