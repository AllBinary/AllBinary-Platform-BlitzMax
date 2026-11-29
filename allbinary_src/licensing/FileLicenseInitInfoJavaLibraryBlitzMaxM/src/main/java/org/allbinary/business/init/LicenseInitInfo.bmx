' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses StringUtil BasicArrayListD BasicArrayList DebugFactory NoDebug_

Type LicenseInitInfo Extends JObject
    Field id_LicenseInitInfo:String
    Field serverVector_LicenseInitInfo:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LicenseInitInfo()
        Self.id_LicenseInitInfo = StringUtil_S.getInstance().EMPTY_STRING
        Self.serverVector_LicenseInitInfo = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_LicenseInitInfo:LicenseInitInfo()
        Self.jfields_LicenseInitInfo()
        Return Self
    End Method
    

    Method getLicenseId:String()
        Return Self.id_LicenseInitInfo
    End Method
    

    Method getServer:String(index:Int)
        Return String(Self.serverVector_LicenseInitInfo.objectArray[index])
    End Method
    

    Method getNumberOfServers:Int()
        Return Self.serverVector_LicenseInitInfo.size()
    End Method
    

    Method setLicenseId(value:String)
        Self.id_LicenseInitInfo = value
    End Method
    

    Method clearServers()
        Self.serverVector_LicenseInitInfo = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method setServer(value:String, index:Int)
        Self.serverVector_LicenseInitInfo.addAt(index, value)
    End Method
    

    Method addServer(value:String)
        Self.serverVector_LicenseInitInfo.add(value)
    End Method
    

    Method getServerList:BasicArrayList()
        Return Self.serverVector_LicenseInitInfo
    End Method
    

    Method setServerList(servers:BasicArrayList)
        If DebugFactory_S.getInstance() = NoDebug__S.getInstance() Then
            Self.serverVector_LicenseInitInfo = servers
        End If
    End Method
End Type

Type LicenseInitInfo_S
    Global jinst:LicenseInitInfo_S

    Function jc:LicenseInitInfo_S()
        If jinst = Null Then
            jinst = New LicenseInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

