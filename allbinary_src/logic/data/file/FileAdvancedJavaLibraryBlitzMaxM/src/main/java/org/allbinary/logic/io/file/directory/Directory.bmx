' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses AbPath Exception FileFactory AbFile PreLogUtil BasicArrayList FileFilter BasicArrayListD FileWrapperUtil

Type Directory Extends JObject
    

    Method jinit_Directory:Directory()
        Return Self
    End Method
    

    Method create:Int(directoryAbPath:AbPath)
        Return Self.create(directoryAbPath.toFileSystemString())
    End Method
    

    Method remove(existingDirectoryAbPath:AbPath)
        Self.remove(existingDirectoryAbPath.toFileSystemString())
    End Method
    

    Method create:Int(directory_l:String)
        Try
            Local directoryFile:AbFile = FileFactory_S.getInstance().getInstance(directory_l)
            If (Not directoryFile.isDirectory()) Then
                PreLogUtil_S.put("Creating Directories: " + directory_l, Self, "create")
                If (Not directoryFile.mkdirs()) Then
                    Return False
                End If
            End If
            Return True
        Catch e:Exception
            PreLogUtil_S.putOE("Error Creating Directories: " + directory_l, Self, "create", e)
            Return False
        End Try
        Return False
    End Method
    

    Method remove(existingDirectory:String)
        Local existingDirectoryFile:AbFile = FileFactory_S.getInstance().getInstance(existingDirectory)
        If existingDirectoryFile.isDirectory() Then
            If existingDirectoryFile.list().Length > 0 Then
                Throw New Exception.jinit_Exception(("Did not remove category: " + existingDirectory) + " because files exist")
            ElseIf existingDirectoryFile.delete_() Then
                PreLogUtil_S.put("Successfully Removed: " + existingDirectory, "Directory", "remove")
            End If
        Else
            Throw New Exception.jinit_Exception("Category Directory Is Missing:" + existingDirectory)
        End If
    End Method
    

    Method search:BasicArrayList(fileFilter_l:FileFilter, file:AbFile)
        Return Self.search(fileFilter_l, file, False)
    End Method
    

    Method search:BasicArrayList(fileFilter_l:FileFilter, file:AbFile, isRecursiveSearch:Int)
        Local fileList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local recursiveFileList:BasicArrayList
        If file.isDirectory() Then
            Local fileArray:Object[] = file.listFilesFileFilter(fileFilter_l)
            If fileArray = Null Then
                Return fileList
            End If
            Local files:AbFile[] = FileWrapperUtil_S.wrapFiles(fileArray)
            If files = Null Then
                Return fileList
            End If
            Local size:Int = files.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                fileList.add(files[index])
                If isRecursiveSearch Then
                    recursiveFileList = Self.search(fileFilter_l, files[index], isRecursiveSearch)
                    fileList.addAllList(recursiveFileList)
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return fileList
    End Method
    

    Method search:BasicArrayList(file:AbFile)
        Return Self.search(file, False)
    End Method
    

    Method search:BasicArrayList(file:AbFile, isRecursiveSearch:Int)
        Local fileList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local recursiveFileList:BasicArrayList
        If file.isDirectory() Then
            Local fileArray:Object[] = file.listFiles()
            If fileArray = Null Then
                Return fileList
            End If
            Local files:AbFile[] = FileWrapperUtil_S.wrapFiles(fileArray)
            If files = Null Then
                Return fileList
            End If
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < files.Length
                fileList.add(files[index])
                If isRecursiveSearch Then
                    recursiveFileList = Self.search(files[index], isRecursiveSearch)
                    fileList.addAllList(recursiveFileList)
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return fileList
    End Method
    

    Method search:BasicArrayList(searchValue:String, file:AbFile)
        Return Self.search(searchValue, file, False)
    End Method
    

    Method search:BasicArrayList(searchValue:String, file:AbFile, isRecursiveSearch:Int)
        Local fileList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local recursiveFileList:BasicArrayList
        If file.isDirectory() Then
            Local fileArray:Object[] = file.listFiles()
            If fileArray = Null Then
                Return fileList
            End If
            Local files:AbFile[] = FileWrapperUtil_S.wrapFiles(fileArray)
            If files = Null Then
                Return fileList
            End If
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < files.Length
                If JR.indexOf(files[index].getPath(), searchValue) >= 0 Then
                    fileList.add(files[index])
                End If
                If isRecursiveSearch Then
                    recursiveFileList = Self.search(searchValue, files[index], isRecursiveSearch)
                    fileList.addAllList(recursiveFileList)
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return fileList
    End Method
    

    Method search:BasicArrayList(level:Int, file:AbFile)
        Return Self.search(level, file, False)
    End Method
    

    Method search:BasicArrayList(level:Int, file:AbFile, isRecursiveSearch:Int)
        Local fileList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local recursiveFileList:BasicArrayList
        If file.isDirectory() Then
            Local fileArray:Object[] = file.listFiles()
            If fileArray = Null Then
                Return fileList
            End If
            Local files:AbFile[] = FileWrapperUtil_S.wrapFiles(fileArray)
            If files = Null Then
                Return fileList
            End If
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < files.Length
                fileList.add(files[index])
                If level <= 0 Then
                    Return fileList
                End If
                recursiveFileList = Self.search(level - 1, files[index], isRecursiveSearch)
                fileList.addAllList(recursiveFileList)
                    index :+ 1
                Wend
            End If
        End If
        Return fileList
    End Method
End Type

Type Directory_S
    Global jinst:Directory_S
    Field instance:Directory

    Function jc:Directory_S()
        If jinst = Null Then
            jinst = New Directory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New Directory.jinit_Directory()
    End Method
    

    Function getInstance:Directory()
        Return Directory_S.jc().instance
    End Function
End Type

