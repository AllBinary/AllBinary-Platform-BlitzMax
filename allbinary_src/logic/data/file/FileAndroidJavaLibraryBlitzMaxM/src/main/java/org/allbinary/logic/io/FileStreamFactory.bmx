' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses NullUtil ResourceUtil Context AbFileInputStream Exception AbFileOutputStream

Type FileStreamFactory Extends JObject
    Field context_FileStreamFactory:Object
    

    Method jinit_FileStreamFactory:FileStreamFactory(context_l:Context)
        Self.context_FileStreamFactory = context_l
        Return Self
    End Method
    

    Method getFileInputStreamInstance:AbFileInputStream(path:String, fileName:String)
        Return New AbFileInputStream.jinit_AbFileInputStream(Self.getContext().openFileInput(fileName))
    End Method
    

    Method getFileOutputStreamInstance:AbFileOutputStream(path:String, fileName:String)
        Local context_l:Context = Self.getContext()
        context_l.deleteFile(fileName)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(context_l.openFileOutput(fileName, 0))
    End Method
    

    Method delete_(path:String, fileName:String)
        Self.getContext().deleteFile(fileName)
    End Method
    

    Method getContext:Context()
        Return jcast_FileStreamFactory_context(Self.context_FileStreamFactory)
    End Method
End Type

Type FileStreamFactory_S
    Global jinst:FileStreamFactory_S
    Field SINGLETON:Object

    Function jc:FileStreamFactory_S()
        If jinst = Null Then
            jinst = New FileStreamFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:FileStreamFactory()
        If FileStreamFactory_S.jc().SINGLETON = NullUtil_S.getInstance().NULL_OBJECT Then
            FileStreamFactory_S.jc().SINGLETON = New FileStreamFactory.jinit_FileStreamFactory(ResourceUtil_S.getInstance().getContext())
        End If
        Return FileStreamFactory(FileStreamFactory_S.jc().SINGLETON)
    End Function
End Type

Function jcast_FileStreamFactory_context:Context(o:Object)
    Return Context(o)
End Function

