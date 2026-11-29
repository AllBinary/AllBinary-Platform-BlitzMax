' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses LogUtil BasicArrayListD BasicArrayList AbFile FileLock Exception AbFileOutputStream StreamUtil FileChannel

Type FileLockUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileLockUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_FileLockUtil:FileLockUtil()
        Self.jfields_FileLockUtil()
        Return Self
    End Method
    

    Method getAll:BasicArrayList(vector:BasicArrayList, isReturnOnFailure:Int)
        Local fileLockVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local file:AbFile = AbFile(vector.get(index))
            Local fileLock_l:FileLock = Self.getLock(file)
            If fileLock_l <> Null Then
                Self.logUtil_t.putF("File Lock Obtained: " + file.getAbsolutePath(), Self, "getAll")
                fileLockVector.add(fileLock_l)
            ElseIf isReturnOnFailure Then
                Self.logUtil_t.putF("Total Locks Obtained: " + String(fileLockVector.size()), Self, "getAll")
                Return fileLockVector
            End If
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF("Total Locks Obtained: " + String(fileLockVector.size()), Self, "getAll")
        Return fileLockVector
    End Method
    

    Method getAllPossible:BasicArrayList(vector:BasicArrayList)
        Return Self.getAll(vector, False)
    End Method
    

    Method getAllOrNone:BasicArrayList(vector:BasicArrayList)
        Local fileLockVector:BasicArrayList = Self.getAll(vector, True)
        If vector.size() <> fileLockVector.size() Then
            Return New BasicArrayListD.jinit_BasicArrayListD()
        Else
            Return fileLockVector
        End If
        Return Null
    End Method
    

    Method getLock:FileLock(file:AbFile)
        Try
            Return Self.getLock(AbFileOutputStream_S.createFromAbFileAppend(file, True))
        Catch e:Exception
            Self.logUtil_t.put("Exception returns null", Self, "getLock", e)
            Return Null
        Finally
        End Try
        Return Null
    End Method
    

    Method getLock:FileLock(fileOutputStream:AbFileOutputStream)
        Try
            Local fileLock_l:FileLock = Self.getLock(fileOutputStream.getChannel())
            Return fileLock_l
        Catch e:Exception
            Self.logUtil_t.put("Exception returns null", Self, "getLock", e)
            Return Null
        Finally
            Self.logUtil_t.putF("Finally - Closing FileOutputStream", Self, "getLock")
            StreamUtil_S.getInstance().close(fileOutputStream)
        End Try
        Return Null
    End Method
    

    Method getLock:FileLock(fileChannel_l:FileChannel)
        Try
            Local fileLock_l:FileLock = fileChannel_l.tryLock()
            Return fileLock_l
        Catch e:Exception
            Self.logUtil_t.put("Exception returns null", Self, "getLock", e)
            Return Null
        Finally
            Self.logUtil_t.putF("Finally - Closing FileChannel", Self, "getLock")
            fileChannel_l.close()
        End Try
        Return Null
    End Method
End Type

Type FileLockUtil_S
    Global jinst:FileLockUtil_S
    Field instance:FileLockUtil

    Function jc:FileLockUtil_S()
        If jinst = Null Then
            jinst = New FileLockUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileLockUtil.jinit_FileLockUtil()
    End Method
    

    Function getInstance:FileLockUtil()
        Return FileLockUtil_S.jc().instance
    End Function
End Type

