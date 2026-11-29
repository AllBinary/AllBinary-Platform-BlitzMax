' Generated Code Do Not Modify
' package views.admin.inventory.listings
' juses LogUtil InventorySearch LogConfigTypes LogConfigTypeFactory CommonStrings Exception InventoryViewSearchInterface SearchRequest LicensingException

Type InventoryViewFactory Extends JObject
    

    Method jinit_InventoryViewFactory:InventoryViewFactory()
        Return Self
    End Method
End Type

Type InventoryViewFactory_S
    Global jinst:InventoryViewFactory_S

    Function jc:InventoryViewFactory_S()
        If jinst = Null Then
            jinst = New InventoryViewFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:InventoryViewSearchInterface(searchRequest_l:SearchRequest)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New InventorySearch.jinit_InventorySearch(searchRequest_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "InventoryViewFactory", "getInstance(SearchRequest)", e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

