' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses LogUtil Directory LogConfigTypeFactory CommonStrings StreamUtil DataOutputStreamFactory AbDataOutputStream InputStream AbFile Exception AbFileInputStream AbPath StringUtil LogConfigTypes StringMaker AbFileLocalInputStream CommonLabels FilePathData AbIOSystem AbPathData BasicArrayList URLGLOBALS FileWrapperUtil File PreLogUtil FileStreamFactory OutputStream FileUtil2

Type FileUtil Extends JObject
    Field logUtil_t:LogUtil
    Field directory_FileUtil_t:Directory
    Field logConfigTypeFactory_FileUtil_t:LogConfigTypeFactory
    Field commonStrings_FileUtil_t:CommonStrings
    Field streamUtil_FileUtil_t:StreamUtil
    Field WRITE_LABEL_FileUtil:String
    Field DATA_LABEL_FileUtil:String
    Field WRITE_METHOD_FileUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.directory_FileUtil_t = Directory_S.getInstance()
        Self.logConfigTypeFactory_FileUtil_t = LogConfigTypeFactory_S.getInstance()
        Self.commonStrings_FileUtil_t = CommonStrings_S.getInstance()
        Self.streamUtil_FileUtil_t = StreamUtil_S.getInstance()
        Self.WRITE_LABEL_FileUtil = "Write file: "
        Self.DATA_LABEL_FileUtil = " data: "
        Self.WRITE_METHOD_FileUtil = "write"
    End Method
    

    Method jinit_FileUtil:FileUtil()
        Self.jfields_FileUtil()
        Return Self
    End Method
    

    Method write(inputStream_l:InputStream, file_l:AbFile)
        Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(file_l)
        Self.write(inputStream_l, dataOutputStream)
    End Method
    

    Method write(inputStream_l:InputStream, dataOutputStream:AbDataOutputStream)
        Try
            dataOutputStream = AbDataOutputStream(StreamUtil_S.getInstance().get(inputStream_l, dataOutputStream, New Int[16384]))
            dataOutputStream.flush()
        Finally
            StreamUtil_S.getInstance().close(dataOutputStream)
        End Try
    End Method
    

    Method write(inputStream_l:InputStream, dataOutputStream:AbDataOutputStream, buffer:Int[])
        Try
            dataOutputStream = AbDataOutputStream(StreamUtil_S.getInstance().get(inputStream_l, dataOutputStream, buffer))
            dataOutputStream.flush()
        Finally
            StreamUtil_S.getInstance().close(dataOutputStream)
        End Try
    End Method
    

    Method copy(dataInputStream:AbFileInputStream, dataOutputStream:AbDataOutputStream)
        Try
            dataOutputStream = AbDataOutputStream(StreamUtil_S.getInstance().get(dataInputStream, dataOutputStream, New Int[16384]))
            dataOutputStream.flush()
        Finally
            StreamUtil_S.getInstance().close(dataOutputStream)
            StreamUtil_S.getInstance().close(dataInputStream)
        End Try
    End Method
    

    Method fixPath:AbPath(file_l:AbFile, path:AbPath, realPath:AbPath, cloud:String)
        Local beginIndex:Int = JR.indexOf(file_l.getPath(), cloud) + (cloud).Length
        Local endIndex:Int = JR.indexOf(file_l.getPath(), file_l.getName())
        Local fixedPathString:String = realPath.toFileSystemString() + (file_l.getPath())[beginIndex..endIndex]
        Local fixedPath:AbPath = New AbPath.jinit_AbPath(fixedPathString, StringUtil_S.getInstance().EMPTY_STRING)
        Self.directory_FileUtil_t.create(fixedPath)
        Local string__l:String = fixedPath.toFileSystemString()
        If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
            Self.logUtil_t.putF(string__l, Self, "fixPath")
        End If
        Local outPath:AbPath = New AbPath.jinit_AbPath(string__l, file_l.getName())
        Return outPath
    End Method
    

    Method copyToCloud(file_l:AbFile, path:AbPath, realPath:AbPath, cloud:String)
        Self.copyToCloud(file_l, path, realPath, cloud, False, False)
    End Method
    

    Method copyToCloud(file_l:AbFile, path:AbPath, realPath:AbPath, cloud:String, overwriteNewer:Int, overwriteAll:Int)
        Try
            Local outPath:AbPath = Self.fixPath(file_l, path, realPath, cloud)
            Local outFile:AbFile = AbFile_S.createAbFileFromAbPath(outPath)
            If (Not Self.copyPrepare(file_l, outFile, overwriteNewer, overwriteAll)) Then
                Return
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("Out File: ")
                    stringBuffer.append(outFile.getPath())
                    stringBuffer.append(" In File: ")
                    stringBuffer.append(file_l.getPath())
                    stringBuffer.append(" to cloud.")
                    Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyToCloud")
                End If
            End If
            Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(outFile)
            Local fileInputStream:AbFileInputStream = New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file_l)
            Self.copy(fileInputStream, dataOutputStream)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILEERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Copying File File: ")
                stringBuffer.append(file_l.toString())
                stringBuffer.append(" to cloud.")
                Self.logUtil_t.put(stringBuffer.toString(), FileUtil_S.getInstance(), "copyToCloud", e)
            End If
            Throw e
        End Try
    End Method
    

    Method copyToCloud(file_l:AbFile, outFile:AbFile)
        Self.copyToCloud(file_l, outFile, False, False)
    End Method
    

    Method copyToCloud(file_l:AbFile, outFile:AbFile, overwriteNewer:Int, overwriteAll:Int)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If (Not Self.copyPrepare(file_l, outFile, overwriteNewer, overwriteAll)) Then
                Return
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append("Out File: ")
                    stringBuffer.append(outFile.getPath())
                    stringBuffer.append(" In File: ")
                    stringBuffer.append(file_l.getPath())
                    stringBuffer.append(" to cloud.")
                    Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyToCloud")
                End If
            End If
            Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(outFile)
            Local fileInputStream:AbFileInputStream = New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file_l)
            Self.copy(fileInputStream, dataOutputStream)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILEERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Copying File File: ")
                stringBuffer.append(file_l.toString())
                stringBuffer.append(" to cloud.")
                Self.logUtil_t.put(stringBuffer.toString(), FileUtil_S.getInstance(), "copyToCloud", e)
            End If
            Throw e
        End Try
    End Method
    

    Method copyPrepare:Int(fromFile:AbFile, toFile:AbFile, overwriteNewer:Int, overwriteAll:Int)
        If toFile.exists() Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If overwriteAll Then
                If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append("Overwriting File: ")
                    stringBuffer.append(toFile.getPath())
                    Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyFile")
                End If
                toFile.delete_()
                toFile.createNewFile()
            ElseIf (toFile.lastModified() < fromFile.lastModified()) And overwriteNewer Then
                If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append("Newer by: ")
                    stringBuffer.appendlong(fromFile.lastModified() - toFile.lastModified())
                    stringBuffer.append("ms ")
                    stringBuffer.append("Copying File: ")
                    stringBuffer.append(toFile.getPath())
                    Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyFile")
                End If
                toFile.delete_()
                toFile.createNewFile()
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append("File Already Exists")
                    If overwriteNewer Then
                        stringBuffer.append(" And Is Not Older")
                    Else
                        stringBuffer.append(" And Not A In Overwrite Mode")
                    End If
                    stringBuffer.append(CommonLabels_S.getInstance().COLON_SEP)
                    stringBuffer.append(toFile.getPath())
                    Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyFile")
                End If
                Return False
            End If
        Else
            toFile.createNewFile()
        End If
        Return True
    End Method
    

    Method copyFile(fromFile:AbFile, toFile:AbFile)
        Self.copyFile(fromFile, toFile, False, False)
    End Method
    

    Method copyFile(fromFile:AbFile, toFile:AbFile, overwriteNewer:Int, overwriteAll:Int)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Copying ")
                stringBuffer.appendlong(Long(fromFile.length()))
                stringBuffer.append(" bytes from File: ")
                stringBuffer.append(fromFile.getPath())
                stringBuffer.append(" to: ")
                stringBuffer.append(toFile.getPath())
                Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyFile")
            End If
            If (Not Self.copyPrepare(fromFile, toFile, overwriteNewer, overwriteAll)) Then
                Return
            End If
            Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(toFile)
            Local fileInputStream:AbFileInputStream = AbFileInputStream_S.createFromAbFile(fromFile)
            Self.copy(fileInputStream, dataOutputStream)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILEERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Copying File fromFile: ")
                stringBuffer.append(fromFile.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(toFile.toString())
                Self.logUtil_t.put(stringBuffer.toString(), FileUtil_S.getInstance(), "copyFile", e)
            End If
            Throw e
        End Try
    End Method
    

    Method copyDirectoryPortion(fromDirectoryAbPath:AbPath, toDirectoryAbPath:AbPath, overwriteNewer:Int, overwriteAll:Int, current:Int, total:Int)
        Local file_l:AbFile = AbFile_S.createAbFileFromAbPath(fromDirectoryAbPath)
        If (Not file_l.isDirectory()) Then
            Throw New Exception.jinit_Exception("Not a directory: " + file_l.getPath())
        End If
        Local fileList:BasicArrayList = Self.directory_FileUtil_t.search(file_l, True)
        Local size:Int = fileList.size()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Searched: ")
        stringBuffer.append(file_l.getPath())
        stringBuffer.append(" Total: ")
        stringBuffer.appendint(size)
        Local portion:Int = (size / total) + 1
        Local start:Int = portion * current
        Local end_:Int = start + portion
        If end_ > size Then
            end_ = size
        End If
        stringBuffer.append(" Section: ")
        stringBuffer.appendint(start)
        stringBuffer.append(" - ")
        stringBuffer.appendint(end_)
        If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
            Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copySomeFilesToDirectory()")
        End If
        Local nextFile:AbFile
        If 1 Then
            Local index:Int = start
            #jl1
            While index < end_
            nextFile = AbFile(fileList.get(index))
            If nextFile.isDirectory() Then
            Else
                Local path:String = New AbPath.jinit_AbPath(nextFile.getPath(), StringUtil_S.getInstance().EMPTY_STRING).getPath()
                Local beginIndex:Int = (fromDirectoryAbPath.getPath()).Length
                If JR.indexOf(path, URLGLOBALS_S.getWebappPath()) < 0 Then
                    beginIndex :- (New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath(), StringUtil_S.getInstance().EMPTY_STRING).getPath()).Length
                End If
                Local newPath:String = toDirectoryAbPath.toFileSystemString() + (path)[beginIndex..]
                Local toFile:AbFile = AbFile_S.createAbFileFromAbPath(New AbPath.jinit_AbPath(newPath, StringUtil_S.getInstance().EMPTY_STRING))
                Self.copyFile(nextFile, toFile, overwriteNewer, overwriteAll)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method copyDirectory(fromFile:AbFile, to_:AbFile)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Copying Directory from: ")
                stringBuffer.append(fromFile.getPath())
                stringBuffer.append(" to: ")
                stringBuffer.append(to_.getPath())
                Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyDirectory")
            End If
            Local newDirectory:String = FileUtil_S.getNewDirectory(fromFile)
            Local newDirectoryAbPath:AbPath = New AbPath.jinit_AbPath((to_.getPath() + AbPathData_S.getInstance().SEPARATOR) + newDirectory, StringUtil_S.getInstance().EMPTY_STRING)
            If (Not Self.directory_FileUtil_t.create(newDirectoryAbPath)) Then
                Throw New Exception.jinit_Exception("Failed to create directory: " + JR.str(newDirectoryAbPath))
            End If
            Local fileArray:AbFile[] = FileWrapperUtil_S.wrapFiles(fromFile.listFiles())
            Local size:Int = fileArray.Length
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Copying ")
                stringBuffer.appendint(size)
                stringBuffer.append(" files from: ")
                stringBuffer.append(fromFile.getPath())
                stringBuffer.append(" to: ")
                stringBuffer.append(to_.getPath())
                Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), "copyDirectory")
            End If
            Local file_l:AbFile
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                file_l = fileArray[index]
                If file_l.isFile() Then
                    Self.copyFile(file_l, AbFile_S.createAbFilePathAndName(newDirectoryAbPath.toString(), file_l.getName()))
                ElseIf file_l.isDirectory() Then
                    Self.copyDirectory(file_l, AbFile_S.createAbFileFromAbPath(newDirectoryAbPath))
                Else
                    Throw New Exception.jinit_Exception("File Copy Error")
                End If
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILEERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Copying Directory fromFile: ")
                stringBuffer.append(fromFile.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(to_.toString())
                Self.logUtil_t.put(stringBuffer.toString(), FileUtil_S.getInstance(), "copyDirectory", e)
            End If
            Throw e
        End Try
    End Method
    

    Method copy:Int(fromAbPath:AbPath, to_:AbPath)
        Local COPY:String = "copy"
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Copying AbPaths from: ")
                stringBuffer.append(fromAbPath.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(to_.toString())
                Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), COPY)
            End If
            If fromAbPath = Null Then
                Throw New Exception.jinit_Exception("Cannot Copy From A Null Location")
            End If
            If to_ = Null Then
                Throw New Exception.jinit_Exception("Cannot Copy To A Null Location")
            End If
            Local fromLocationFile:AbFile = AbFile_S.createAbFileFromAbPath(fromAbPath)
            Local toLocationFile:AbFile = AbFile_S.createAbFileFromAbPath(to_)
            If fromLocationFile.isFile() Then
                If toLocationFile.isDirectory() Then
                    Local file_l:AbFile = AbFile_S.createAbFileWithChild(toLocationFile, fromLocationFile.getName())
                    Self.copyFile(fromLocationFile, file_l)
                    If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Copied file=")
                        stringBuffer.append(fromLocationFile.getName())
                        stringBuffer.append(" from: ")
                        stringBuffer.append(fromLocationFile.getPath())
                        stringBuffer.append(" to: ")
                        stringBuffer.append(toLocationFile.getPath())
                        Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), COPY)
                    End If
                Else
                    Self.copyFile(fromLocationFile, toLocationFile)
                    If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Copied file with new name ")
                        stringBuffer.append(" from: ")
                        stringBuffer.append(fromLocationFile.getPath())
                        stringBuffer.append(" to: ")
                        stringBuffer.append(toLocationFile.getPath())
                        Self.logUtil_t.putF(stringBuffer.toString(), FileUtil_S.getInstance(), COPY)
                    End If
                End If
            ElseIf fromLocationFile.isDirectory() And toLocationFile.isDirectory() Then
                If (fromAbPath.toFileSystemString())[(fromAbPath.toFileSystemString()).Length - 1] = File_S.jc().separatorChar Then
                    If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                        Self.logUtil_t.putF("Copying subdirectories", FileUtil_S.getInstance(), COPY)
                    End If
                    Local fileArray:AbFile[] = FileWrapperUtil_S.wrapFiles(fromLocationFile.listFiles())
                    If 1 Then
                        Local index:Int = 0
                        #jl3
                        While index < fileArray.Length
                        Local file_l:AbFile = fileArray[index]
                        If file_l.isFile() Then
                            Local aFile:AbFile = AbFile_S.createAbFileWithChild(toLocationFile, file_l.getName())
                            Self.copyFile(file_l, aFile)
                        ElseIf file_l.isDirectory() Then
                            Self.copyDirectory(file_l, toLocationFile)
                        Else
                            Throw New Exception.jinit_Exception("File Copy Error")
                        End If
                            index :+ 1
                        Wend
                    End If
                    If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                        Self.logUtil_t.putF("Copied subdirectories", FileUtil_S.getInstance(), COPY)
                    End If
                Else
                    If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                        Self.logUtil_t.putF("Copyinhg directory", FileUtil_S.getInstance(), COPY)
                    End If
                    Self.copyDirectory(fromLocationFile, toLocationFile)
                    If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILE) Then
                        Self.logUtil_t.putF("Copied directory", FileUtil_S.getInstance(), COPY)
                    End If
                End If
            End If
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(Self.logConfigTypeFactory_FileUtil_t.FILEERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Copying fromAbPath: ")
                stringBuffer.append(fromAbPath.toString())
                stringBuffer.append(" to: ")
                stringBuffer.append(to_.toString())
                Self.logUtil_t.put(stringBuffer.toString(), FileUtil_S.getInstance(), COPY, e)
            End If
            Throw e
        End Try
        Return False
    End Method
    

    Method shouldSkip:Int(file_l:AbFile, skipFiles:String[])
        Local size:Int = skipFiles.Length
        Local skipFile:String = ""
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            skipFile = skipFiles[index]
            If (file_l.getPath()).Compare(skipFile) = 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
    

    Method write(filePath:String, string__l:String)
        Local dataOutputStream:AbDataOutputStream = Null
        Try
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.WRITE_LABEL_FileUtil).append(filePath).append(Self.DATA_LABEL_FileUtil).append(string__l).toString(), Self, Self.WRITE_METHOD_FileUtil)
            Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
            Local fileOutputStream:OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, filePath)
            dataOutputStream = New AbDataOutputStream.jinit_AbDataOutputStream(fileOutputStream)
            dataOutputStream.write(JR.string_getBytes(string__l), 0, (string__l).Length)
            dataOutputStream.flush()
        Finally
            StreamUtil_S.getInstance().close(dataOutputStream)
        End Try
    End Method
    

    Method loadFileAsList:BasicArrayList(file_l:AbFile, max:Int, byteArray1:Int[])
        Return FileUtil2_S.getInstance().loadFileAsList(file_l, max, byteArray1)
    End Method
End Type

Type FileUtil_S
    Global jinst:FileUtil_S
    Field instance:FileUtil

    Function jc:FileUtil_S()
        If jinst = Null Then
            jinst = New FileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileUtil.jinit_FileUtil()
    End Method
    

    Function getInstance:FileUtil()
        Return FileUtil_S.jc().instance
    End Function
    

    Function getNewDirectory:String(fromFile:AbFile)
        Local newDirectory:String = fromFile.getPath()
        Local separatorChar:String = FilePathData_S.getInstance().PATH_START
        If AbIOSystem_S.getInstance().isType("com.vobject.appengine.java.io") Then
            separatorChar = AbPathData_S.getInstance().SEPARATOR
        End If
        Local lastIndex:Int = JR.lastIndexOf(newDirectory, separatorChar)
        If lastIndex >= (newDirectory).Length Then
            newDirectory = (newDirectory)[0..(newDirectory).Length - 1]
            lastIndex = JR.lastIndexOf(newDirectory, separatorChar)
        End If
        Return (newDirectory)[lastIndex..(newDirectory).Length]
    End Function
End Type

