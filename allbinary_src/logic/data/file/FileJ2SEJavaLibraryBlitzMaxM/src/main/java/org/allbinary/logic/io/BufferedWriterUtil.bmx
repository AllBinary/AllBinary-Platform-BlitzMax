' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses LogUtil CommonStrings CommonLabels AbFile AbPathData StringMaker Exception BufferedWriter FileWriter AbFileNativeUtil

Type BufferedWriterUtil Extends JObject
    Field logUtil_BufferedWriterUtil_t:LogUtil
    Field commonStrings_BufferedWriterUtil_t:CommonStrings
    Field commonLabels_BufferedWriterUtil_t:CommonLabels
    Field REMOVING_OLD_BufferedWriterUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BufferedWriterUtil()
        Self.logUtil_BufferedWriterUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_BufferedWriterUtil_t = CommonStrings_S.getInstance()
        Self.commonLabels_BufferedWriterUtil_t = CommonLabels_S.getInstance()
        Self.REMOVING_OLD_BufferedWriterUtil = "Remove old for overwriting: "
    End Method

    Method jinit_BufferedWriterUtil:BufferedWriterUtil()
        Self.jfields_BufferedWriterUtil()
        Return Self
    End Method
    

    Method overwrite(path:String, data:String)
        Local abFile_l:AbFile = AbFile_S.createAbFile(path)
        If abFile_l.exists() Then
            Self.logUtil_BufferedWriterUtil_t.putF(Self.REMOVING_OLD_BufferedWriterUtil + path, Self, Self.commonStrings_BufferedWriterUtil_t.CREATE)
            abFile_l.delete_()
        Else
            Local name:String = AbPathData_S.getInstance().removeNameFromPath(path)
            Local abFileDirectory:AbFile = AbFile_S.createAbFile(name)
            If abFileDirectory.exists() Then
            Else
                Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
                Self.logUtil_BufferedWriterUtil_t.putF(stringBuilder.append(Self.commonStrings_BufferedWriterUtil_t.CREATE).append(Self.commonLabels_BufferedWriterUtil_t.COLON_SEP).append(name).toString(), Self, Self.commonStrings_BufferedWriterUtil_t.CREATE)
                Local result:Int = abFileDirectory.mkdirs()
                stringBuilder.delete_(0, stringBuilder.length())
                Self.logUtil_BufferedWriterUtil_t.putF(stringBuilder.append(Self.commonLabels_BufferedWriterUtil_t.RESULT_).appendboolean(result).toString(), Self, Self.commonStrings_BufferedWriterUtil_t.CREATE)
            End If
        End If
        Self.write(abFile_l, data)
    End Method
    

    Method overwrite(abFile_l:AbFile, data:String)
        If abFile_l.exists() Then
            Self.logUtil_BufferedWriterUtil_t.putF(Self.REMOVING_OLD_BufferedWriterUtil + abFile_l.getPath(), Self, Self.commonStrings_BufferedWriterUtil_t.CREATE)
            abFile_l.delete_()
        Else
            Local name:String = AbPathData_S.getInstance().removeNameFromPath(abFile_l.getAbsolutePath())
            Local abFileDirectory:AbFile = AbFile_S.createAbFile(name)
            If abFileDirectory.exists() Then
            Else
                Local stringBuilder:StringMaker = New StringMaker.jinit_StringMaker()
                Self.logUtil_BufferedWriterUtil_t.putF(stringBuilder.append(Self.commonStrings_BufferedWriterUtil_t.CREATE).append(Self.commonLabels_BufferedWriterUtil_t.COLON_SEP).append(name).toString(), Self, Self.commonStrings_BufferedWriterUtil_t.CREATE)
                Local result:Int = abFileDirectory.mkdirs()
                stringBuilder.delete_(0, stringBuilder.length())
                Self.logUtil_BufferedWriterUtil_t.putF(stringBuilder.append(Self.commonLabels_BufferedWriterUtil_t.RESULT_).appendboolean(result).toString(), Self, Self.commonStrings_BufferedWriterUtil_t.CREATE)
            End If
        End If
        Self.write(abFile_l, data)
    End Method
    

    Method write(abFile_l:AbFile, data:String)
        Local fileOut:BufferedWriter = New BufferedWriter.jinit_BufferedWriter(New FileWriter.jinit_FileWriter(AbFileNativeUtil_S.get(abFile_l)))
        fileOut.write(data, 0, (data).Length)
        fileOut.newLine()
        fileOut.flush()
    End Method
End Type

Type BufferedWriterUtil_S
    Global jinst:BufferedWriterUtil_S
    Field instance:BufferedWriterUtil

    Function jc:BufferedWriterUtil_S()
        If jinst = Null Then
            jinst = New BufferedWriterUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BufferedWriterUtil.jinit_BufferedWriterUtil()
    End Method
    

    Function getInstance:BufferedWriterUtil()
        Return BufferedWriterUtil_S.jc().instance
    End Function
End Type

