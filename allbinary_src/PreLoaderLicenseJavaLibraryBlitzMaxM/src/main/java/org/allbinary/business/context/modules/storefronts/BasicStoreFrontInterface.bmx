' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefronts
' juses BasicArrayList Exception

Interface BasicStoreFrontInterface
    Method getTestHtmlPath:String()
    Method getCurrentHostName:String()
    Method getCurrentHostNamePath:String()
    Method getCurrentHomeHostName:String()
    Method getCurrentHomeHostNamePath:String()
    Method getName:String()
    Method getUserName:String()
    Method getBasketName:String()
    Method getHomeHostName:String()
    Method getHomeHostNamePath:String()
    Method getHostName:String()
    Method getHostNamePath:String()
    Method getTestHomeHostName:String()
    Method getTestHomeHostNamePath:String()
    Method getTestHostName:String()
    Method getTestHostNamePath:String()
    Method getStaticPath:String()
    Method getCategoryPath:String()
    Method getSubStores:BasicArrayList()
    Method getTagLocation:String()
    Method getPackageLocation:String()
    Method getInventoryControl:String()
    Method getFtp:String()
    Method getFtpPath:String()
    Method getFtpUserName:String()
    Method getFtpPassword:String()
    Method getTestFtp:String()
    Method getTestFtpPath:String()
    Method getTestFtpUserName:String()
    Method getTestFtpPassword:String()
    Method getTimeCreated:String()
    Method getLastModified:String()
End Interface

Type BasicStoreFrontInterface_S
    Global jinst:BasicStoreFrontInterface_S

    Function jc:BasicStoreFrontInterface_S()
        If jinst = Null Then
            jinst = New BasicStoreFrontInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

