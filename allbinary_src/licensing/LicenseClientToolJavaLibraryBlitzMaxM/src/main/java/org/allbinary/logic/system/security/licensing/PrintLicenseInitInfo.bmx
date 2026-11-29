' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LicenseInitInfoUtil PATH_GLOBALS Exception FileFactory JSystem LicenseInitInfo BasicArrayList

Type PrintLicenseInitInfo Extends JObject
    

    Method jinit_PrintLicenseInitInfo:PrintLicenseInitInfo(options:String[])
        LicenseInitInfoUtil_S.getInstance().setFilePath(PrintLicenseInitInfo_S.jc().PATH + PATH_GLOBALS_S.getInstance().INIT_PATH)
        Return Self
    End Method
    

    Method getLicenseInitInfo:LicenseInitInfo()
        Local licenseInitInfoUtil_l:LicenseInitInfoUtil = LicenseInitInfoUtil_S.getInstance()
        If FileFactory_S.getInstance().isFile(licenseInitInfoUtil_l.getFilePath()) Then
            Return licenseInitInfoUtil_l.read()
        Else
            JR.out_println("No Licence File at: " + licenseInitInfoUtil_l.getFilePath())
            Return New LicenseInitInfo.jinit_LicenseInitInfo()
        End If
        Return Null
    End Method
    

    Method printInitInfo()
        Try
            Local licenseInitInfo_l:LicenseInitInfo = Self.getLicenseInitInfo()
            JR.out_println("License ID: " + licenseInitInfo_l.getLicenseId())
            Local list:BasicArrayList = licenseInitInfo_l.getServerList()
            Local size:Int = list.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                JR.out_println("Lic Serv: " + JR.str(list.get(index)))
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            JR.out_print("Error: " + JR.str(e))
            e.printStackTrace()
        End Try
    End Method
End Type

Type PrintLicenseInitInfo_S
    Global jinst:PrintLicenseInitInfo_S
    Field PATH:String

    Function jc:PrintLicenseInitInfo_S()
        If jinst = Null Then
            jinst = New PrintLicenseInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PATH = "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"
    End Method
    

    Function main(args:String[])
        Local initInfo:PrintLicenseInitInfo = New PrintLicenseInitInfo.jinit_PrintLicenseInitInfo(args)
        initInfo.printInitInfo()
    End Function
End Type

