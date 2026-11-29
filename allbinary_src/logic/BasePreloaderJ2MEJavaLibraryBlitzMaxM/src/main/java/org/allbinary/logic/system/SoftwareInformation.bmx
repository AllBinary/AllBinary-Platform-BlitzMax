' Generated Code Do Not Modify
' package org.allbinary.logic.system
' juses StringMaker KotlinUtil CommonSeps

Type SoftwareInformation Extends JObject
    Field name_SoftwareInformation:String
    Field shortName_SoftwareInformation:String
    Field version_SoftwareInformation:String
    

    Method jinit_SoftwareInformation:SoftwareInformation(name:String, version:String, shortName:String)
        Self.name_SoftwareInformation = name
        Self.version_SoftwareInformation = version
        Self.shortName_SoftwareInformation = New StringMaker.jinit_StringMaker().append(shortName).append(KotlinUtil_S.getShortName()).toString()
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_SoftwareInformation
    End Method
    

    Method getVersion:String()
        Return Self.version_SoftwareInformation
    End Method
    

    Method toShortString:String()
        Return Self.shortName_SoftwareInformation
    End Method
    

    Method toString:String()
        Local NAME:String = "Name: "
        Local VERSION:String = "Version: "
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(NAME)
        stringBuffer.append(Self.getName())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(VERSION)
        stringBuffer.append(Self.getVersion())
        Return stringBuffer.toString()
    End Method
End Type

Type SoftwareInformation_S
    Global jinst:SoftwareInformation_S

    Function jc:SoftwareInformation_S()
        If jinst = Null Then
            jinst = New SoftwareInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

