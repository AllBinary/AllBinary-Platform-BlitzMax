' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses TableMappingInterface JBoolean BasicArrayList Exception ContextConfigurationInterface

Interface StoreFrontInterface Extends TableMappingInterface
    Method isNameValid:JBoolean()
    Method isValid:JBoolean()
    Method nameValidationInfo:String()
    Method validationInfo:String()
    Method getTestHtmlPath:String()
    Method getCurrentHostName:String()
    Method getCurrentHostNamePath:String()
    Method getCurrentHomeHostName:String()
    Method getCurrentHomeHostNamePath:String()
    Method getName:String()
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
    Method getContextConfigurationInterface:ContextConfigurationInterface()
    Method setContextConfigurationInterface(contextConfigurationInterface_l:ContextConfigurationInterface)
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
    Method setName(value:String)
    Method setBasketName(value:String)
    Method setHomeHostName(value:String)
    Method setHomeHostNamePath(value:String)
    Method setHostName(value:String)
    Method setHostNamePath(value:String)
    Method setTestHomeHostName(value:String)
    Method setTestHomeHostNamePath(value:String)
    Method setTestHostName(value:String)
    Method setTestHostNamePath(value:String)
    Method setImagePath(value:String)
    Method setStaticPath(value:String)
    Method setCategoryPath(value:String)
    Method setPackageLocation(value:String)
    Method setInventoryControl(value:String)
    Method setFtp(value:String)
    Method setFtpPath(value:String)
    Method setFtpUserName(value:String)
    Method setFtpPassword(value:String)
    Method setTestFtp(value:String)
    Method setTestFtpPath(value:String)
    Method setTestFtpUserName(value:String)
    Method setTestFtpPassword(value:String)
    Method setTimeCreated(value:String)
    Method setLastModified(value:String)
    Method install(current:Int, total:Int)
End Interface

Type StoreFrontInterface_S
    Global jinst:StoreFrontInterface_S

    Function jc:StoreFrontInterface_S()
        If jinst = Null Then
            jinst = New StoreFrontInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

