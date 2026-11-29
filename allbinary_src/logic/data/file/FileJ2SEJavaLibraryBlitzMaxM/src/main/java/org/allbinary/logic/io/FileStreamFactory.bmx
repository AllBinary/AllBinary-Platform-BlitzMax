' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses NullUtil AbPath AbFile AbFileInputStream Exception AbFileOutputStream

Type FileStreamFactory Extends JObject
    

    Method jinit_FileStreamFactory:FileStreamFactory()
        Return Self
    End Method
    

    Method getFileInputStreamInstance:AbFileInputStream(path:String, fileName:String)
        Local FILEABPATH:AbPath = New AbPath.jinit_AbPath(path, fileName)
        Local file:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH)
        Return AbFileInputStream_S.createFromAbFile(file)
    End Method
    

    Method getFileOutputStreamInstance:AbFileOutputStream(path:String, fileName:String)
        Local FILEABPATH:AbPath = New AbPath.jinit_AbPath(path, fileName)
        Local file:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH)
        If file.exists() Then
            file.delete_()
            file.createNewFile()
        End If
        Return AbFileOutputStream_S.createFromAbFile(file)
    End Method
    

    Method delete_(path:String, fileName:String)
        Local FILEABPATH:AbPath = New AbPath.jinit_AbPath(path, fileName)
        Local file:AbFile = AbFile_S.createAbFileFromAbPath(FILEABPATH)
        file.delete_()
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
            FileStreamFactory_S.jc().SINGLETON = New FileStreamFactory.jinit_FileStreamFactory()
        End If
        Return FileStreamFactory(FileStreamFactory_S.jc().SINGLETON)
    End Function
End Type

