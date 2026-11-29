' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type DownloadItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_DownloadItemsHelperFactory:DownloadItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(DownloadItemsHelperFactory_S.jc().FACTORYNAME, DownloadItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type DownloadItemsHelperFactory_S
    Global jinst:DownloadItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:DownloadItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New DownloadItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.DownloadItemsHelper"
        Self.FACTORYNAME = "DownloadItemsHelperFactory"
    End Method
End Type

