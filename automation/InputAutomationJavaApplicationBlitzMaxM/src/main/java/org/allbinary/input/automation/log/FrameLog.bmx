' Generated Code Do Not Modify
' package org.allbinary.input.automation.log
' juses JLong StringMaker Exception BasicArrayList CommonSeps ImageOutputData LongUtil FileOutputStream File

Type FrameLog Extends JObject
    Field frame_FrameLog:JLong
    Field infoStringBuffer_FrameLog:StringMaker
    Field actionsStringBuffer_FrameLog:StringMaker

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FrameLog()
        Self.infoStringBuffer_FrameLog = New StringMaker.jinit_StringMaker()
        Self.actionsStringBuffer_FrameLog = New StringMaker.jinit_StringMaker()
    End Method
    

    Method jinit_FrameLog:FrameLog(frame:JLong)
        Self.jfields_FrameLog()
        Self.frame_FrameLog = frame
        Return Self
    End Method
    

    Method addInfo(infoString:String)
        Self.infoStringBuffer_FrameLog.append(infoString)
    End Method
    

    Method addActions(vectorOfStrings:BasicArrayList)
        Local size:Int = vectorOfStrings.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.addAction(String(vectorOfStrings.get(index)))
                index :+ 1
            Wend
        End If
    End Method
    

    Method addAction(action:String)
        Self.actionsStringBuffer_FrameLog.append(action)
        Self.actionsStringBuffer_FrameLog.append(CommonSeps_S.getInstance().NEW_LINE)
    End Method
    

    Method write()
        Local filePathStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        filePathStringBuffer.append(ImageOutputData_S.jc().SAVE_PATH)
        filePathStringBuffer.append(LongUtil_S.fillIn(Self.frame_FrameLog.toString()))
        filePathStringBuffer.append(".txt")
        Local filePath:String = filePathStringBuffer.toString()
        Local fileOutputStream_l:FileOutputStream = New FileOutputStream.jinit_FileOutputStream(New File.jinit_File(filePath))
        fileOutputStream_l.write(FrameLog_S.jc().frameBytes)
        fileOutputStream_l.write(JR.string_getBytes(Self.getFrame().toString()))
        fileOutputStream_l.write(10)
        fileOutputStream_l.write(FrameLog_S.jc().info)
        fileOutputStream_l.write(JR.string_getBytes(Self.infoStringBuffer_FrameLog.toString()))
        fileOutputStream_l.write(10)
        fileOutputStream_l.write(FrameLog_S.jc().actions)
        fileOutputStream_l.write(JR.string_getBytes(Self.actionsStringBuffer_FrameLog.toString()))
        fileOutputStream_l.close()
    End Method
    

    Method getFrame:JLong()
        Return Self.frame_FrameLog
    End Method
End Type

Type FrameLog_S
    Global jinst:FrameLog_S
    Field frameBytes:Int[]
    Field info:Int[]
    Field actions:Int[]

    Function jc:FrameLog_S()
        If jinst = Null Then
            jinst = New FrameLog_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.frameBytes = JR.string_getBytes(JR.newString("Frame: "))
        Self.info = JR.string_getBytes(JR.newString("Info: ~n"))
        Self.actions = JR.string_getBytes(JR.newString("Actions: ~n"))
    End Method
End Type

