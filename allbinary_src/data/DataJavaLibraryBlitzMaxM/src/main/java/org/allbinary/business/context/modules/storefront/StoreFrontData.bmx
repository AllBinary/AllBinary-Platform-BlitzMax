' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront
' juses

Type StoreFrontData Extends JObject
    Field CANCEL:String
    Field SELECT_:String
    Field INSTALL:String
    Field INSTALL_COMPLETE:String
    Field NAME:String
    Field CURRENTHOSTNAME:String
    Field CURRENTHOSTNAMEPATH:String
    Field CURRENTHOMEHOSTNAME:String
    Field CURRENTHOMEHOSTNAMEPATH:String
    Field HOMEHOSTNAME:String
    Field HOMEHOSTNAMEPATH:String
    Field HOSTNAME:String
    Field HOSTNAMEPATH:String
    Field TESTHOMEHOSTNAME:String
    Field TESTHOMEHOSTNAMEPATH:String
    Field TESTHOSTNAME:String
    Field TESTHOSTNAMEPATH:String
    Field IMAGEPATH:String
    Field STATICPATH:String
    Field CATEGORYPATH:String
    Field INVENTORYCONTROL:String
    Field CONFIGURATION:String
    Field SUBSTORES:String
    Field TAGLOCATION:String
    Field PACKAGELOCATION:String
    Field FTP:String
    Field FTPPATH:String
    Field FTPUSERNAME:String
    Field FTPPASSWORD:String
    Field TESTFTP:String
    Field TESTFTPPATH:String
    Field TESTFTPUSERNAME:String
    Field TESTFTPPASSWORD:String
    Field SELECTSTORENAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontData()
        Self.CANCEL = "Cancel Store Front"
        Self.SELECT_ = "Select Store Front"
        Self.INSTALL = "Install Store Front"
        Self.INSTALL_COMPLETE = "Install Store Front Complete"
        Self.NAME = "STOREFRONT_NAME"
        Self.CURRENTHOSTNAME = "STOREFRONT_CURRENTHOSTNAME"
        Self.CURRENTHOSTNAMEPATH = "STOREFRONT_CURRENTHOSTNAMEPATH"
        Self.CURRENTHOMEHOSTNAME = "STOREFRONT_CURRENTHOMEHOSTNAME"
        Self.CURRENTHOMEHOSTNAMEPATH = "STOREFRONT_CURRENTHOMEHOSTNAMEPATH"
        Self.HOMEHOSTNAME = "STOREFRONT_HOMEHOSTNAME"
        Self.HOMEHOSTNAMEPATH = "STOREFRONT_HOMEHOSTNAMEPATH"
        Self.HOSTNAME = "STOREFRONT_HOSTNAME"
        Self.HOSTNAMEPATH = "STOREFRONT_HOSTNAMEPATH"
        Self.TESTHOMEHOSTNAME = "STOREFRONT_TESTHOMEHOSTNAME"
        Self.TESTHOMEHOSTNAMEPATH = "STOREFRONT_TESTHOMEHOSTNAMEPATH"
        Self.TESTHOSTNAME = "STOREFRONT_TESTHOSTNAME"
        Self.TESTHOSTNAMEPATH = "STOREFRONT_TESTHOSTNAMEPATH"
        Self.IMAGEPATH = "STOREFRONT_IMAGEPATH"
        Self.STATICPATH = "STOREFRONT_STATICPATH"
        Self.CATEGORYPATH = "STOREFRONT_CATEGORYPATH"
        Self.INVENTORYCONTROL = "STOREFRONT_INVENTORYCONTROL"
        Self.CONFIGURATION = "STOREFRONT_CONFIGURATION"
        Self.SUBSTORES = "STOREFRONT_SUBSTORES"
        Self.TAGLOCATION = "STOREFRONT_TAGLOCATION"
        Self.PACKAGELOCATION = "STOREFRONT_PACKAGELOCATION"
        Self.FTP = "STOREFRONT_FTP"
        Self.FTPPATH = "STOREFRONT_FTPPATH"
        Self.FTPUSERNAME = "STOREFRONT_FTPUSERNAME"
        Self.FTPPASSWORD = "STOREFRONT_FTPPASSWORD"
        Self.TESTFTP = "STOREFRONT_TESTFTP"
        Self.TESTFTPPATH = "STOREFRONT_TESTFTPPATH"
        Self.TESTFTPUSERNAME = "STOREFRONT_TESTFTPUSERNAME"
        Self.TESTFTPPASSWORD = "STOREFRONT_TESTFTPPASSWORD"
        Self.SELECTSTORENAME = "STOREFRONT_SELECTSTORENAME"
    End Method

    Method jinit_StoreFrontData:StoreFrontData()
        Self.jfields_StoreFrontData()
        Return Self
    End Method
End Type

Type StoreFrontData_S
    Global jinst:StoreFrontData_S
    Field instance:StoreFrontData

    Function jc:StoreFrontData_S()
        If jinst = Null Then
            jinst = New StoreFrontData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontData.jinit_StoreFrontData()
    End Method
    

    Function getInstance:StoreFrontData()
        Return StoreFrontData_S.jc().instance
    End Function
End Type

