' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log
' juses Globals LogUtil CommonStrings Exception

Type TestRemoteLogUtil Extends JObject
    

    Method jinit_TestRemoteLogUtil:TestRemoteLogUtil()
        Globals_S.getInstance().init(ClassLoader_S.getSystemClassLoader(), TestRemoteLogUtil_S.jc().PATH)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.put(commonStrings_l.EXCEPTION, "Test", "TestClass", New Exception.jinit_Exception("Pretend Exception"))
        Return Self
    End Method
End Type

Type TestRemoteLogUtil_S
    Global jinst:TestRemoteLogUtil_S
    Field PATH:String

    Function jc:TestRemoteLogUtil_S()
        If jinst = Null Then
            jinst = New TestRemoteLogUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PATH = "G:\mnt\bc\mydev\work\allbinary_src\licensing\data\"
    End Method
    

    Function main(args:String[])
        New TestRemoteLogUtil.jinit_TestRemoteLogUtil()
    End Function
End Type

