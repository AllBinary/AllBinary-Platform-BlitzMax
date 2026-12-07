' Generated Code Do Not Modify
' package views.admin.storefront.statistics
' juses HttpStoreComponentView LogUtil StoreFrontInterface DomNodeInterface StoreFrontFactory RealTimeStoreFrontStatisticsView RealTimeStoreFrontStatistics TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory

Type StoreFrontStatisticsComponent Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView
    Field newStoreFrontInterface:StoreFrontInterface
    Field domNodeInterface_StoreFrontStatisticsComponent_t:DomNodeInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontStatisticsComponent()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontStatisticsComponent:StoreFrontStatisticsComponent(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_StoreFrontStatisticsComponent()
        Self.newStoreFrontInterface = StoreFrontInterface(StoreFrontFactory_S.getInstance(transformInfoInterface_l.getStoreName()))
        Self.domNodeInterface_StoreFrontStatisticsComponent_t = New RealTimeStoreFrontStatisticsView.jinit_RealTimeStoreFrontStatisticsView(New RealTimeStoreFrontStatistics.jinit_RealTimeStoreFrontStatistics(Self.newStoreFrontInterface), Self.getWeblisketSession().getRole())
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(jcast_StoreFrontStatisticsComponent_domnodeinterface(Self.domNodeInterface_StoreFrontStatisticsComponent_t))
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

Type StoreFrontStatisticsComponent_S
    Global jinst:StoreFrontStatisticsComponent_S

    Function jc:StoreFrontStatisticsComponent_S()
        If jinst = Null Then
            jinst = New StoreFrontStatisticsComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_StoreFrontStatisticsComponent_domnodeinterface:DomNodeInterface(o:Object)
    Return DomNodeInterface(o)
End Function

