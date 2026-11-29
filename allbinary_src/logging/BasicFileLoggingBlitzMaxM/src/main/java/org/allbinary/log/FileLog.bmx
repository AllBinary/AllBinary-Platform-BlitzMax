' Generated Code Do Not Modify
' package org.allbinary.log
' juses StringUtil File BufferedWriter RandomAccessFile FileWriter JSystem Exception StringMaker CommonSeps BufferedReader FileReader LogFormatUtil Throwable

Type FileLog Extends JObject
    

    Method jinit_FileLog:FileLog()
        Return Self
    End Method
End Type

Type FileLog_S
    Global jinst:FileLog_S
    Field stringUtil_t:StringUtil
    Field logLength:Long
    Field logPath:String
    Field extension:String
    Field fileName:String
    Field backupFileName:String
    Field ORG_ALLBINARY:String
    Field firstTime:Int
    Field logFile:File
    Field logFileBak:File
    Field fileOut:BufferedWriter
    Field backupIndex:Int

    Function jc:FileLog_S()
        If jinst = Null Then
            jinst = New FileLog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.logLength = 33000000:Long
        Self.logPath = "g:\log\"
        Self.extension = JR.newString("dat")
        Self.fileName = JR.newString("log." + FileLog_S.jc().extension)
        Self.backupFileName = (FileLog_S.jc().fileName + ".bak")
        Self.ORG_ALLBINARY = "org.allbinary: "
        Self.firstTime = True
        Self.logFile = New File.jinit_File(FileLog_S.jc().logPath, FileLog_S.jc().fileName)
    End Method
    

    Function createLogFile:Int()
        Try
            FileLog_S.jc().logFile = New File.jinit_File(FileLog_S.jc().logPath, FileLog_S.jc().fileName)
            If (Not FileLog_S.jc().firstTime) Then
                FileLog_S.jc().fileOut = New BufferedWriter.jinit_BufferedWriter(New FileWriter.jinit_FileWriter(FileLog_S.jc().logFile))
            Else
                FileLog_S.jc().firstTime = False
                Local raFile:RandomAccessFile = New RandomAccessFile.jinit_RandomAccessFile(FileLog_S.jc().logFile, "rw")
                raFile.seek(raFile.length())
                FileLog_S.jc().fileOut = New BufferedWriter.jinit_BufferedWriter(New FileWriter.jinit_FileWriter(raFile.getFD()))
            End If
            Local canWrite:Int = FileLog_S.jc().logFile.canWrite()
            Return canWrite
        Catch e:Exception
            JR.out_println("Error Creating Log: " + JR.str(e))
            Return False
        End Try
        Return False
    End Function
    

    Function createLogFileBackup:Int()
        Try
            Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
            FileLog_S.jc().logFileBak = New File.jinit_File(FileLog_S.jc().logPath, stringMaker_l.append(FileLog_S.jc().backupFileName).append(CommonSeps_S.getInstance().PERIOD).appendint(FileLog_S.jc().backupIndex).toString())
            #jl1
            While FileLog_S.jc().logFileBak.isFile()
                FileLog_S.jc().backupIndex :+ 1
                stringMaker_l.delete_(0, stringMaker_l.length())
                FileLog_S.jc().logFileBak = New File.jinit_File(FileLog_S.jc().logPath, stringMaker_l.append(FileLog_S.jc().backupFileName).append(CommonSeps_S.getInstance().PERIOD).appendint(FileLog_S.jc().backupIndex).toString())
            Wend
            Local line:String = ""
            Local tmpOut:BufferedWriter = New BufferedWriter.jinit_BufferedWriter(New FileWriter.jinit_FileWriter(FileLog_S.jc().logFileBak))
            Local tmpIn:BufferedReader = New BufferedReader.jinit_BufferedReader(New FileReader.jinit_FileReader(FileLog_S.jc().logFile))
            #jl2
            While tmpIn.ready()
                line = tmpIn.readLine()
                tmpOut.write(line, 0, (line).Length)
                tmpOut.newLine()
            Wend
            tmpOut.flush()
            tmpOut.close()
            tmpIn.close()
            FileLog_S.jc().logFile.delete_()
            Return True
        Catch e:Exception
            JR.out_println("Error Creating Backup: " + JR.str(e))
            Return False
        End Try
        Return False
    End Function
    

    Function put:String(specialMessage:String, anyType:Object, functionName:String)
        Return FileLog_S.put(specialMessage, anyType, functionName, Null)
    End Function
    

    Function put:String(specialMessage:String, anyType:Object, functionName:String, exception_l:Throwable)
        Try
            If FileLog_S.jc().firstTime = True Then
                FileLog_S.createLogFileBackup()
                If FileLog_S.createLogFile() = False Then
                    Return JR.newString("Log File Creation Error")
                End If
            End If
            Local length:Long = Long(FileLog_S.jc().logFile.length())
            If length > FileLog_S.jc().logLength Then
                If (Not (FileLog_S.createLogFileBackup())) Or (FileLog_S.createLogFile() = False) Then
                    Return JR.newString("Couldn't Create a Backup file")
                End If
            End If
            Local className:String = JR.newString(FileLog_S.jc().stringUtil_t.NULL_STRING)
            If functionName = Null Then
                functionName = JR.newString(FileLog_S.jc().stringUtil_t.NULL_STRING)
            End If
            If specialMessage = Null Then
                specialMessage = JR.newString(FileLog_S.jc().stringUtil_t.NULL_STRING)
            End If
            If JR.className(anyType) <> Null Then
                className = JR.newString(JR.className(anyType))
            End If
            Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception_l)
            FileLog_S.jc().fileOut.write(message, 0, (message).Length)
            FileLog_S.jc().fileOut.newLine()
            FileLog_S.jc().fileOut.flush()
            Return JR.newString(FileLog_S.jc().ORG_ALLBINARY + message)
        Catch e:Exception
            Return JR.newString("Error: " + JR.str(e))
        End Try
        Return ""
    End Function
    

    Function put:String(specialMessage:String, className:String, functionName:String)
        Return FileLog_S.put(specialMessage, className, functionName, Null)
    End Function
    

    Function put:String(specialMessage:String, className:String, functionName:String, exception_l:Exception)
        Try
            If FileLog_S.jc().firstTime = True Then
                FileLog_S.createLogFileBackup()
                If FileLog_S.createLogFile() = False Then
                    Return JR.newString("Log File Creation Error")
                End If
            End If
            Local length:Long = Long(FileLog_S.jc().logFile.length())
            If length > FileLog_S.jc().logLength Then
                If (Not (FileLog_S.createLogFileBackup())) Or (FileLog_S.createLogFile() = False) Then
                    Return JR.newString("Couldn't Create a Backup file")
                End If
            End If
            If functionName = Null Then
                functionName = JR.newString(FileLog_S.jc().stringUtil_t.NULL_STRING)
            End If
            If specialMessage = Null Then
                specialMessage = JR.newString(FileLog_S.jc().stringUtil_t.NULL_STRING)
            End If
            Local message:String = LogFormatUtil_S.getInstance().get(className, functionName, specialMessage, exception_l)
            FileLog_S.jc().fileOut.write(message, 0, (message).Length)
            FileLog_S.jc().fileOut.newLine()
            FileLog_S.jc().fileOut.flush()
            Return JR.newString(FileLog_S.jc().ORG_ALLBINARY + message)
        Catch e:Exception
            Return JR.newString("Error: " + JR.str(e))
        End Try
        Return ""
    End Function
    

    Function getFilePath:String()
        Return (FileLog_S.jc().logPath + FileLog_S.jc().fileName)
    End Function
End Type

