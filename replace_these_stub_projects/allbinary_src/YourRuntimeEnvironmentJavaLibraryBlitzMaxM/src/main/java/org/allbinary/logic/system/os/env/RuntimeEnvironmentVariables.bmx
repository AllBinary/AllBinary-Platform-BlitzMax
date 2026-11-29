' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.env
' juses LogUtil CommonStrings JSystem Properties Process OperatingSystemFactory GenericOperatingSystem OperatingSystems Exception Runtime InputStreamReader BufferedReader LogConfigTypes LogConfigTypeFactory

Type RuntimeEnvironmentVariables Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RuntimeEnvironmentVariables()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_RuntimeEnvironmentVariables:RuntimeEnvironmentVariables()
        Self.jfields_RuntimeEnvironmentVariables()
        Return Self
    End Method
    

    Method getTest1:String()
        Return JSystem_S.getProperty("java.java.home")
    End Method
    

    Method getVariable:String(var_:String)
        Local environmentVariables:Properties = Self.get()
        Return environmentVariables.getProperty(var_)
    End Method
    

    Method get:Properties()
        Try
            Local process_l:Process
            Local environmentVariables:Properties = New Properties.jinit_Properties()
            Local operatingSystemInterface:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
            Local osName:String = operatingSystemInterface.getName()
            Local linuxCommand:String = "env"
            Local windowsCommand:String = "cmd.exe /c set"
            Local solarisCommand:String = linuxCommand
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            If (osName).Compare(operatingSystems_l.LINUX) = 0 Then
                process_l = Runtime_S.getRuntime().exec(linuxCommand)
            ElseIf JR.indexOf(osName, operatingSystems_l.WINDOWS) >= 0 Then
                process_l = Runtime_S.getRuntime().exec(windowsCommand)
            ElseIf (osName).Compare(operatingSystems_l.SOLARIS) = 0 Then
                process_l = Runtime_S.getRuntime().exec(solarisCommand)
            Else
                Throw New Exception.jinit_Exception()
            End If
            Local processInputStreamReader:InputStreamReader = New InputStreamReader.jinit_InputStreamReader(process_l.getInputStream())
            Local bufferedReader_l:BufferedReader = New BufferedReader.jinit_BufferedReader(processInputStreamReader)
            Local keyValuePair:String = ""
            #jl1
            While (JR.setS(keyValuePair, bufferedReader_l.readLine())) <> Null
                Local index:Int = JR.indexOf(keyValuePair, Chr(Asc("=")))
                Local key:String = (keyValuePair)[0..index]
                Local value:String = (keyValuePair)[index + 1..]
                environmentVariables.put(key, value)
            Wend
            Return environmentVariables
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "get()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getTempDir:String()
        Try
            Return JSystem_S.getProperty("java.io.tmpdir")
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getTempDir()", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
    

    Method getLibraryPath:String()
        Try
            Return JSystem_S.getProperty("java.library.path")
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getLibraryPath()", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
    

    Method getClassPath:String()
        Try
            Return JSystem_S.getProperty("java.class.path")
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getClassPath()", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
    

    Method updateLibraryPath(libPath:String)
        Try
            Local existingPath:String = Self.getLibraryPath()
            JSystem_S.setProperty("java.library.path", (libPath + ":") + existingPath)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "updateLibraryPath()", e)
            End If
        End Try
    End Method
    

    Method getUserHome:String()
        Try
            Return JSystem_S.getProperty("user.home")
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getUserHome()", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
    

    Method getUserDir:String()
        Try
            Return JSystem_S.getProperty("user.dir")
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getUserDir()", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
    

    Method set()
        Try
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "get()", e)
            End If
        End Try
    End Method
    

    Method setVariable(var_:String, val:String)
        Try
            Local process_l:Process
            Local operatingSystemInterface:GenericOperatingSystem = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance()
            Local operatingSystems_l:OperatingSystems = OperatingSystems_S.getInstance()
            Local osName:String = operatingSystemInterface.getName()
            Local windowsCommand:String = (("cmd.exe /c set" + var_) + "=") + val
            If (osName).Compare(operatingSystems_l.LINUX) = 0 Then
                Throw New Exception.jinit_Exception()
            ElseIf JR.indexOf(osName, operatingSystems_l.WINDOWS) >= 0 Then
                process_l = Runtime_S.getRuntime().exec(windowsCommand)
            ElseIf (osName).Compare(operatingSystems_l.SOLARIS) = 0 Then
                Throw New Exception.jinit_Exception()
            Else
                Throw New Exception.jinit_Exception()
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().OSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setVariable()", e)
            End If
        End Try
    End Method
End Type

Type RuntimeEnvironmentVariables_S
    Global jinst:RuntimeEnvironmentVariables_S

    Function jc:RuntimeEnvironmentVariables_S()
        If jinst = Null Then
            jinst = New RuntimeEnvironmentVariables_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

