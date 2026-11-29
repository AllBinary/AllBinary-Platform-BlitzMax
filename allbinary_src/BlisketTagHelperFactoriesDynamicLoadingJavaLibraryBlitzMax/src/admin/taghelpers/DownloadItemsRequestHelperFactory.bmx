' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type DownloadItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_DownloadItemsRequestHelperFactory:DownloadItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(DownloadItemsRequestHelperFactory_S.jc().FACTORYNAME, DownloadItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type DownloadItemsRequestHelperFactory_S
    Global jinst:DownloadItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:DownloadItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New DownloadItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.DownloadItemsRequestHelper"
        Self.FACTORYNAME = "DownloadItemsRequestHelperFactory"
    End Method
End Type

