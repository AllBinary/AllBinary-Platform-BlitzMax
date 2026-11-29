' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeClientInformationInterface NoOperatingSystem GenericOperatingSystem TsUtil StringUtil BasicArrayListUtil BasicArrayList StringMaker CommonSeps AbeClientInformationData StdUtil ABHashtable SystemHardwareFactory HardwareInterface

Type ClientInformation Extends JObject Implements AbeClientInformationInterface
    Field operatingSystemInterface_ClientInformation:GenericOperatingSystem
    Field tsUtil_ClientInformation_t:TsUtil
    Field name_ClientInformation:String
    Field shortName_ClientInformation:String
    Field version_ClientInformation:String
    Field specialName_ClientInformation:String
    Field hardSale_ClientInformation:Int
    Field licenseId_ClientInformation:String
    Field licenseServers_ClientInformation:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ClientInformation()
        Self.operatingSystemInterface_ClientInformation = NoOperatingSystem_S.jc().NO_OPERATING_SYSTEM
        Self.tsUtil_ClientInformation_t = TsUtil_S.getInstance()
        Self.hardSale_ClientInformation = True
        Self.licenseId_ClientInformation = StringUtil_S.getInstance().EMPTY_STRING
        Self.licenseServers_ClientInformation = BasicArrayListUtil_S.getInstance().getImmutableInstance()
    End Method
    

    Method jinit_ClientInformation:ClientInformation(name:String, version:String, specialName:String, shortName:String)
        Self.jfields_ClientInformation()
        Self.name_ClientInformation = name
        Self.version_ClientInformation = version
        Self.specialName_ClientInformation = specialName
        Self.shortName_ClientInformation = New StringMaker.jinit_StringMaker().append(shortName).append(CommonSeps_S.getInstance().UNDERSCORE).append(version).toString()
        Self.init()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method getOperatingSystemInterface:GenericOperatingSystem()
        Return Self.operatingSystemInterface_ClientInformation
    End Method
    

    Method getName:String()
        Return Self.name_ClientInformation
    End Method
    

    Method getSpecialName:String()
        Return Self.specialName_ClientInformation
    End Method
    

    Method getVersion:String()
        Return Self.version_ClientInformation
    End Method
    

    Method getLicenseId:String()
        Return Self.licenseId_ClientInformation
    End Method
    

    Method getLicenseServers:BasicArrayList()
        Return Self.licenseServers_ClientInformation
    End Method
    

    Method getLicenseServer:String(index:Int)
        Return String(Self.licenseServers_ClientInformation.objectArray[index])
    End Method
    

    Method getNumberOfLicenseServers:Int()
        Return Self.licenseServers_ClientInformation.size()
    End Method
    

    Method toHashtable:ABHashtable()
        Local abeClientInformationData_l:AbeClientInformationData = AbeClientInformationData_S.getInstance()
        Local genericOperatingSystem_l:GenericOperatingSystem = Self.getOperatingSystemInterface()
        Local clientInfoHashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        clientInfoHashtable.put(abeClientInformationData_l.NAME, Self.name_ClientInformation)
        clientInfoHashtable.put(abeClientInformationData_l.VERSION, Self.version_ClientInformation)
        clientInfoHashtable.put(abeClientInformationData_l.SPECIALNAME, Self.specialName_ClientInformation)
        clientInfoHashtable.put(abeClientInformationData_l.LICENSEID, Self.getLicenseId())
        clientInfoHashtable.put(abeClientInformationData_l.OSNAME, genericOperatingSystem_l.getName())
        clientInfoHashtable.put(abeClientInformationData_l.OSARCH, genericOperatingSystem_l.getArch())
        clientInfoHashtable.put(abeClientInformationData_l.OSVERSION, genericOperatingSystem_l.getVersion())
        clientInfoHashtable.put(abeClientInformationData_l.OS, genericOperatingSystem_l.toString())
        Local hardwareInterface_l:HardwareInterface = SystemHardwareFactory_S.getInstance().getInstance(genericOperatingSystem_l)
        Local hardwareString:String = hardwareInterface_l.toString()
        clientInfoHashtable.put(abeClientInformationData_l.HARDWARE, hardwareString)
        Return clientInfoHashtable
    End Method
    

    Method isSameId:Int(alicenseId:String)
        If Self.tsUtil_ClientInformation_t.compareTo(Self.getLicenseId(), alicenseId) = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isLargerOrDifferentServerList:Int(list:BasicArrayList)
        Local size:Int = list.size() - 1
        Local currentSize:Int = Self.licenseServers_ClientInformation.size() - 1
        If size > currentSize Then
            Return True
        End If
        If 1 Then
            Local index:Int = size
            #jl1
            While index >= 0
            Local newServerName:String = String(list.objectArray[index])
            If 1 Then
                Local index2:Int = currentSize
                #jl2
                While index2 >= 0
                Local nextOldServerName:String = String(Self.licenseServers_ClientInformation.objectArray[index])
                If Self.tsUtil_ClientInformation_t.compareTo(newServerName, nextOldServerName) <> 0 Then
                    Return True
                End If
                    index2 :- 1
                Wend
            End If
                index :- 1
            Wend
        End If
        Return False
    End Method
    

    Method setHardSale(hardSale:Int)
        Self.hardSale_ClientInformation = hardSale
    End Method
    

    Method isHardSale:Int()
        Return Self.hardSale_ClientInformation
    End Method
    

    Method setOperatingSystemInterface(operatingSystemInterface:GenericOperatingSystem)
        Self.operatingSystemInterface_ClientInformation = operatingSystemInterface
    End Method
    

    Method setLicenseId(licenseId:String)
        Self.licenseId_ClientInformation = licenseId
    End Method
    

    Method setLicenseServers(licenseServers:BasicArrayList)
        Self.licenseServers_ClientInformation = licenseServers
    End Method
    

    Method toShortString:String()
        Return Self.shortName_ClientInformation
    End Method
End Type

Type ClientInformation_S
    Global jinst:ClientInformation_S

    Function jc:ClientInformation_S()
        If jinst = Null Then
            jinst = New ClientInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

