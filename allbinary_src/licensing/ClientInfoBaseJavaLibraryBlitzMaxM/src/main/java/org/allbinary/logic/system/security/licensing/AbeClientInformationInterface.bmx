' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses GenericOperatingSystem BasicArrayList ABHashtable

Interface AbeClientInformationInterface
    Method init()
    Method getOperatingSystemInterface:GenericOperatingSystem()
    Method getName:String()
    Method getSpecialName:String()
    Method getVersion:String()
    Method getLicenseId:String()
    Method getLicenseServers:BasicArrayList()
    Method getLicenseServer:String(index:Int)
    Method getNumberOfLicenseServers:Int()
    Method toHashtable:ABHashtable()
    Method isSameId:Int(alicenseId:String)
    Method isLargerOrDifferentServerList:Int(vector:BasicArrayList)
    Method isHardSale:Int()
    Method toShortString:String()
End Interface

Type AbeClientInformationInterface_S
    Global jinst:AbeClientInformationInterface_S

    Function jc:AbeClientInformationInterface_S()
        If jinst = Null Then
            jinst = New AbeClientInformationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

