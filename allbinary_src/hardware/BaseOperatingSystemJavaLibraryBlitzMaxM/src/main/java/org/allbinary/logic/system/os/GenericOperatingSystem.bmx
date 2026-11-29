' Generated Code Do Not Modify
' package org.allbinary.logic.system.os
' juses OperatingSystemInterface CharacterSet SystemProperties StringValidationUtil StringUtil CommonSeps StringMaker

Type GenericOperatingSystem Extends JObject Implements OperatingSystemInterface
    Field osName_GenericOperatingSystem:String
    Field osArch_GenericOperatingSystem:String
    Field osVersion_GenericOperatingSystem:String
    Field characterSet_GenericOperatingSystem_t:CharacterSet
    Field scalable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericOperatingSystem()
        Self.characterSet_GenericOperatingSystem_t = New CharacterSet.jinit_CharacterSet()
        Self.scalable = False
    End Method
    

    Method jinit_GenericOperatingSystem:GenericOperatingSystem()
        Self.jfields_GenericOperatingSystem()
        Local systemProperties_l:SystemProperties = SystemProperties_S.getInstance()
        Local stringValidationUtil_l:StringValidationUtil = StringValidationUtil_S.getInstance()
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        If stringValidationUtil_l.isEmpty(systemProperties_l.getName()) Then
            Self.osName_GenericOperatingSystem = EMPTY_STRING
        Else
            Self.osName_GenericOperatingSystem = systemProperties_l.getName()
        End If
        If stringValidationUtil_l.isEmpty(systemProperties_l.getArch()) Then
            Self.osArch_GenericOperatingSystem = EMPTY_STRING
        Else
            Self.osArch_GenericOperatingSystem = systemProperties_l.getArch()
        End If
        If stringValidationUtil_l.isEmpty(systemProperties_l.getVersion()) Then
            Self.osVersion_GenericOperatingSystem = EMPTY_STRING
        Else
            Self.osVersion_GenericOperatingSystem = systemProperties_l.getVersion()
        End If
        Return Self
    End Method
    

    Method getName:String()
        Return Self.osName_GenericOperatingSystem
    End Method
    

    Method getVersion:String()
        Return Self.osVersion_GenericOperatingSystem
    End Method
    

    Method getArch:String()
        Return Self.osArch_GenericOperatingSystem
    End Method
    

    Method getCharacterSet:CharacterSet()
        Return Self.characterSet_GenericOperatingSystem_t
    End Method
    

    Method isOverScan:Int()
        Return False
    End Method
    

    Method getOverScanXPercent:Int()
        Return 100
    End Method
    

    Method getOverScanYPercent:Int()
        Return 100
    End Method
    

    Method isScalable:Int()
        Return Self.scalable
    End Method
    

    Method isAutoHide:Int()
        Return False
    End Method
    

    Method toString:String()
        Local NEW_LINE:String = CommonSeps_S.getInstance().NEW_LINE
        Local osBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        osBuffer.append("Operating System Info: ~n")
        osBuffer.append(Self.getName())
        osBuffer.append(NEW_LINE)
        osBuffer.append(Self.getArch())
        osBuffer.append(NEW_LINE)
        osBuffer.append(Self.getVersion())
        osBuffer.append(NEW_LINE)
        osBuffer.append(StringUtil_S.getInstance().toString(Self.getCharacterSet()))
        osBuffer.append(NEW_LINE)
        Return osBuffer.toString()
    End Method
End Type

Type GenericOperatingSystem_S
    Global jinst:GenericOperatingSystem_S

    Function jc:GenericOperatingSystem_S()
        If jinst = Null Then
            jinst = New GenericOperatingSystem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

