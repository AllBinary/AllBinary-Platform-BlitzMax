' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses AbFileInterface StringUtil File Exception AbPath IOException URI FilenameFilter FileFilter TsUtil

Type AbFile Extends JObject Implements AbFileInterface
    Field file_AbFile_t:File
    

    Method jinit_AbFile:AbFile(file_l:File)
        Self.file_AbFile_t = file_l
        Return Self
    End Method
    

    Method getFile:File()
        Return Self.file_AbFile_t
    End Method
    

    Method getName:String()
        Return Self.file_AbFile_t.getName()
    End Method
    

    Method getParent:String()
        Return Self.file_AbFile_t.getParent()
    End Method
    

    Method getParentFile:Object()
        Return Self.file_AbFile_t.getParentFile()
    End Method
    

    Method getPath:String()
        Return Self.file_AbFile_t.getPath()
    End Method
    

    Method isAbsolute:Int()
        Return Self.file_AbFile_t.isAbsolute()
    End Method
    

    Method getAbsolutePath:String()
        Return Self.file_AbFile_t.getAbsolutePath()
    End Method
    

    Method getAbsoluteFile:Object()
        Return Self.file_AbFile_t.getAbsoluteFile()
    End Method
    

    Method getCanonicalPath:String()
        Return Self.file_AbFile_t.getCanonicalPath()
    End Method
    

    Method getCanonicalFile:Object()
        Return Self.file_AbFile_t.getCanonicalFile()
    End Method
    

    Method toURI:URI()
        Return Self.file_AbFile_t.toURI()
    End Method
    

    Method canRead:Int()
        Return Self.file_AbFile_t.canRead()
    End Method
    

    Method canWrite:Int()
        Return Self.file_AbFile_t.canWrite()
    End Method
    

    Method exists:Int()
        Return Self.file_AbFile_t.exists()
    End Method
    

    Method isDirectory:Int()
        Return Self.file_AbFile_t.isDirectory()
    End Method
    

    Method isFile:Int()
        Return Self.file_AbFile_t.isFile()
    End Method
    

    Method isHidden:Int()
        Return Self.file_AbFile_t.isHidden()
    End Method
    

    Method lastModified:Long()
        Return Self.file_AbFile_t.lastModified()
    End Method
    

    Method length:Long()
        Return Long(Self.file_AbFile_t.length())
    End Method
    

    Method createNewFile:Int()
        Return Self.file_AbFile_t.createNewFile()
    End Method
    

    Method delete_:Int()
        Return Self.file_AbFile_t.delete_()
    End Method
    

    Method deleteOnExit()
        Self.file_AbFile_t.deleteOnExit()
    End Method
    

    Method list:String[]()
        Return Self.file_AbFile_t.list()
    End Method
    

    Method listWithFilter:String[](filter:FilenameFilter)
        Return Self.file_AbFile_t.list(filter)
    End Method
    

    Method listFiles:Object[]()
        Return Object[](Self.file_AbFile_t.listFiles())
    End Method
    

    Method listFilesFileNameFilter:Object[](filter:FilenameFilter)
        Return Object[](Self.file_AbFile_t.listFiles(filter))
    End Method
    

    Method listFilesFileFilter:Object[](filter:FileFilter)
        Return Object[](Self.file_AbFile_t.listFiles(filter))
    End Method
    

    Method mkdir:Int()
        Return Self.file_AbFile_t.mkdir()
    End Method
    

    Method mkdirs:Int()
        Return Self.file_AbFile_t.mkdirs()
    End Method
    

    Method renameTo:Int(dest:AbFile)
        Return Self.file_AbFile_t.renameTo(dest.getFile())
    End Method
    

    Method setLastModified:Int(time:Long)
        Return Self.file_AbFile_t.setLastModified(time)
    End Method
    

    Method setReadOnly:Int()
        Return Self.file_AbFile_t.setReadOnly()
    End Method
    

    Method setWritable:Int(writable:Int, ownerOnly:Int)
        Return Self.file_AbFile_t.setExecutable(writable, ownerOnly)
    End Method
    

    Method setWritable:Int(writable:Int)
        Return Self.file_AbFile_t.setWritable(writable)
    End Method
    

    Method setReadable:Int(readable:Int, ownerOnly:Int)
        Return Self.file_AbFile_t.setReadable(readable, ownerOnly)
    End Method
    

    Method setReadable:Int(readable:Int)
        Return Self.file_AbFile_t.setReadable(readable)
    End Method
    

    Method setExecutable:Int(executable:Int, ownerOnly:Int)
        Return Self.file_AbFile_t.setExecutable(executable, ownerOnly)
    End Method
    

    Method setExecutable:Int(executable:Int)
        Return Self.file_AbFile_t.setExecutable(executable)
    End Method
    

    Method canExecute:Int()
        Return Self.file_AbFile_t.canExecute()
    End Method
    

    Method getTotalSpace:Long()
        Return Self.file_AbFile_t.getTotalSpace()
    End Method
    

    Method getFreeSpace:Long()
        Return Self.file_AbFile_t.getFreeSpace()
    End Method
    

    Method getUsableSpace:Long()
        Return Self.file_AbFile_t.getUsableSpace()
    End Method
    

    Method compareTo:Int(pathname:File)
        Return Self.file_AbFile_t.compareTo(pathname)
    End Method
    

    Method equals:Int(obj:Object)
        Return TsUtil_S.getInstance().equalsNotstring(Self.file_AbFile_t, obj)
    End Method
    

    Method jhashCode:Int()
        Return JR.hashCode(Self.file_AbFile_t)
    End Method
    

    Method toString:String()
        Return Self.file_AbFile_t.toString()
    End Method
End Type

Type AbFile_S
    Global jinst:AbFile_S
    Field NULL_FILE:AbFile

    Function jc:AbFile_S()
        If jinst = Null Then
            jinst = New AbFile_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_FILE = AbFile_S.createAbFileFromRawPath(StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Function createAbFileWithChild:AbFile(file_l:AbFile, childPathName:String)
        Return New AbFile.jinit_AbFile(New File.jinit_File(file_l.getFile(), childPathName))
    End Function
    

    Function createAbFile:AbFile(filePath:String)
        Return New AbFile.jinit_AbFile(New File.jinit_File(New AbPath.jinit_AbPath(filePath, StringUtil_S.getInstance().EMPTY_STRING).toFileSystemString()))
    End Function
    

    Function createAbFilePathAndName:AbFile(filePath:String, fileName:String)
        Return New AbFile.jinit_AbFile(New File.jinit_File(New AbPath.jinit_AbPath(filePath, StringUtil_S.getInstance().EMPTY_STRING).toFileSystemString(), fileName))
    End Function
    

    Function createAbFileFromAbPath:AbFile(abPath_l:AbPath)
        Return New AbFile.jinit_AbFile(New File.jinit_File(abPath_l.toFileSystemString()))
    End Function
    

    Function createAbFileFromRawPath:AbFile(filePath:String)
        Return New AbFile.jinit_AbFile(New File.jinit_File(filePath))
    End Function
End Type

