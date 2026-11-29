' Generated Code Do Not Modify
' package views.admin.inventory.listings
' juses LogUtil ProductListing ProductListingInterface LogConfigTypes LogConfigTypeFactory CommonStrings Exception SearchRequest

Type ProductListingFactory Extends JObject
    

    Method jinit_ProductListingFactory:ProductListingFactory()
        Return Self
    End Method
End Type

Type ProductListingFactory_S
    Global jinst:ProductListingFactory_S

    Function jc:ProductListingFactory_S()
        If jinst = Null Then
            jinst = New ProductListingFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ProductListingInterface(searchRequest_l:SearchRequest)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return ProductListingInterface(New ProductListing.jinit_ProductListing(searchRequest_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                logUtil_l.put(commonStrings_l.EXCEPTION, "ProductListingFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

