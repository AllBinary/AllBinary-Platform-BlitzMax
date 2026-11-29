' Generated Code Do Not Modify
' package views.generic.advertisement.area
' juses HttpStoreComponentView DomNodeInterface LogUtil AdvertisementAreaData TransformInfoInterface Exception AdvertisementAreasEntityFactory AdvertisementAreasEntityInterface AdvertisementAreaInterface LogConfigTypes LogConfigTypeFactory Node Document

Type AdvertisementAreaView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field advertisementAreaName_AdvertisementAreaView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvertisementAreaView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AdvertisementAreaView:AdvertisementAreaView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_AdvertisementAreaView()
        Self.advertisementAreaName_AdvertisementAreaView = String(Self.getPropertiesHashMap().get(AdvertisementAreaData_S.getInstance().NAME))
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local advertisementAreasEntityInterface_l:AdvertisementAreasEntityInterface = AdvertisementAreasEntityFactory_S.getInstance()
            Local advertisementAreaInterface_l:AdvertisementAreaInterface = advertisementAreasEntityInterface_l.get(Self.getTransformInfoInterface().getStoreName(), Self.advertisementAreaName_AdvertisementAreaView)
            Return Null
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type AdvertisementAreaView_S
    Global jinst:AdvertisementAreaView_S

    Function jc:AdvertisementAreaView_S()
        If jinst = Null Then
            jinst = New AdvertisementAreaView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

