' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses AbFileOutputStream AbDataOutputStream AbFile Exception FileStreamFactory

Type DataOutputStreamFactory Extends JObject

    Method jinit_DataOutputStreamFactory:DataOutputStreamFactory()
        Return Self
    End Method
    

    Method getInstanceForAbFile:AbDataOutputStream(file:AbFile)
        Local idFileOutputStream:AbFileOutputStream = AbFileOutputStream_S.createFromAbFile(file)
        Local idOutData:AbDataOutputStream = New AbDataOutputStream.jinit_AbDataOutputStream(idFileOutputStream)
        Return idOutData
    End Method
    

    Method getInstance:AbDataOutputStream(filePath:String, fileName:String)
        Local fileStreamFactory_l:FileStreamFactory = FileStreamFactory_S.getInstance()
        Local fileOutputStream:AbFileOutputStream = fileStreamFactory_l.getFileOutputStreamInstance(filePath, fileName)
        Local idOutData:AbDataOutputStream = New AbDataOutputStream.jinit_AbDataOutputStream(fileOutputStream)
        Return idOutData
    End Method
End Type

Type DataOutputStreamFactory_S
    Global jinst:DataOutputStreamFactory_S
    Field instance:DataOutputStreamFactory

    Function jc:DataOutputStreamFactory_S()
        If jinst = Null Then
            jinst = New DataOutputStreamFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DataOutputStreamFactory.jinit_DataOutputStreamFactory()
    End Method
    

    Function getInstance:DataOutputStreamFactory()
        Return DataOutputStreamFactory_S.jc().instance
    End Function
End Type

