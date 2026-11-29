' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses ResourceUtil Context FileNotFoundException Exception AbFile

Type FileFactory Extends JObject
    Field context_FileFactory_t:Context
    

    Method jinit_FileFactory:FileFactory(context_l:Context)
        Self.context_FileFactory_t = context_l
        Return Self
    End Method
    

    Method isFile:Int(path:String)
        Try
            Self.context_FileFactory_t.openFileInput(path)
            Return True
        Catch e:FileNotFoundException
            Return False
        End Try
        Return False
    End Method
    

    Method getContext:Context()
        Return Self.context_FileFactory_t
    End Method
    

    Method getFile:AbFile(filePath:String)
        Return AbFile_S.createAbFileFromRawPath(filePath)
    End Method
    

    Method getInstance:AbFile(file:AbFile, childFilePath:String)
        Return AbFile_S.createAbFileWithChild(file, childFilePath)
    End Method
End Type

Type FileFactory_S
    Global jinst:FileFactory_S
    Field SINGLETON:FileFactory

    Function jc:FileFactory_S()
        If jinst = Null Then
            jinst = New FileFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New FileFactory.jinit_FileFactory(ResourceUtil_S.getInstance().getContext())
    End Method
    

    Function getInstance:FileFactory()
        Return FileFactory_S.jc().SINGLETON
    End Function
End Type

