' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses BufferedReader InputStreamReader JSystem BasicArrayListD BasicArrayList LicenseInitInfoUtil PrintLicenseInitInfo PATH_GLOBALS Exception FileFactory LicenseInitInfo File FileReader LineNumberReader

Type SetLicenseInitInfo Extends JObject
    Field vector_SetLicenseInitInfo:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SetLicenseInitInfo()
        Self.vector_SetLicenseInitInfo = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_SetLicenseInitInfo:SetLicenseInitInfo(options:String[])
        Self.jfields_SetLicenseInitInfo()
        LicenseInitInfoUtil_S.getInstance().setFilePath(PrintLicenseInitInfo_S.jc().PATH + PATH_GLOBALS_S.getInstance().INIT_PATH)
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < options.Length
            Self.vector_SetLicenseInitInfo.add(options[index])
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method getLicenseInitInfo:LicenseInitInfo()
        Local licenseInitInfoUtil_l:LicenseInitInfoUtil = LicenseInitInfoUtil_S.getInstance()
        If FileFactory_S.getInstance().isFile(licenseInitInfoUtil_l.INITFILENAME) Then
            Return licenseInitInfoUtil_l.read()
        Else
            Return New LicenseInitInfo.jinit_LicenseInitInfo()
        End If
        Return Null
    End Method
    

    Method createNewLicenseInitInfo(licenceServerVector:BasicArrayList)
        Try
            If licenceServerVector = Null Then
                Throw New Exception.jinit_Exception("null BasicArrayList Passed - Just Make Empty if you want")
            End If
            Local licenseInitInfo_l:LicenseInitInfo = Self.getLicenseInitInfo()
            JR.out_println("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
            licenseInitInfo_l.clearServers()
            Local file_l:File = New File.jinit_File(PrintLicenseInitInfo_S.jc().PATH + "licenseservers.txt")
            Local reader:FileReader = New FileReader.jinit_FileReader(file_l)
            Local lineNumberReader_l:LineNumberReader = New LineNumberReader.jinit_LineNumberReader(reader)
            #jl2
            While lineNumberReader_l.ready()
                licenseInitInfo_l.addServer(lineNumberReader_l.readLine())
            Wend
            LicenseInitInfoUtil_S.getInstance().write(licenseInitInfo_l)
            LicenseInitInfoUtil_S.getInstance().read()
        Catch e:Exception
            JR.out_print("Error: " + JR.str(e))
            e.printStackTrace()
        End Try
    End Method
End Type

Type SetLicenseInitInfo_S
    Global jinst:SetLicenseInitInfo_S
    Field stdinput:BufferedReader

    Function jc:SetLicenseInitInfo_S()
        If jinst = Null Then
            jinst = New SetLicenseInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.stdinput = New BufferedReader.jinit_BufferedReader(New InputStreamReader.jinit_InputStreamReader(JSystem_S.jc().in))
    End Method
    

    Function main(args:String[])
        Local initInfo:SetLicenseInitInfo = New SetLicenseInitInfo.jinit_SetLicenseInitInfo(args)
        initInfo.createNewLicenseInitInfo(New BasicArrayListD.jinit_BasicArrayListD())
    End Function
End Type

