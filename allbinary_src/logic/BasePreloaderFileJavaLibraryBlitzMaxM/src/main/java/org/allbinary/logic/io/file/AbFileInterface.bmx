' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses IOException FilenameFilter URI

Interface AbFileInterface
    Method canRead:Int()
    Method canWrite:Int()
    Method createNewFile:Int()
    Method delete_:Int()
    Method deleteOnExit()
    Method exists:Int()
    Method getAbsolutePath:String()
    Method getCanonicalPath:String()
    Method getParent:String()
    Method getPath:String()
    Method isAbsolute:Int()
    Method isDirectory:Int()
    Method isFile:Int()
    Method isHidden:Int()
    Method lastModified:Long()
    Method length:Long()
    Method list:String[]()
    Method listWithFilter:String[](filter:FilenameFilter)
    Method mkdir:Int()
    Method mkdirs:Int()
    Method setLastModified:Int(time:Long)
    Method setReadOnly:Int()
    Method toURI:URI()
End Interface

Type AbFileInterface_S
    Global jinst:AbFileInterface_S

    Function jc:AbFileInterface_S()
        If jinst = Null Then
            jinst = New AbFileInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

