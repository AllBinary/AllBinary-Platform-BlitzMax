' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.zip
' juses LogUtil CommonStrings AbFile ZipOutputStream AbFileOutputStream StreamUtil StringMaker AbFileInputStream ZipEntry Exception BasicArrayList ZipInputStream FileUtil DataOutputStreamFactory AbDataOutputStream

Type ZipFileUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ZipFileUtil_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ZipFileUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ZipFileUtil_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_ZipFileUtil:ZipFileUtil()
        Self.jfields_ZipFileUtil()
        Return Self
    End Method
    

    Method create(outFilename:String, fileBasicArrayList:BasicArrayList)
        Try
            Local zipFile:AbFile = AbFile_S.createAbFile(outFilename)
            If zipFile.exists() Then
                zipFile.delete_()
            End If
            zipFile.createNewFile()
            Local outputStream:ZipOutputStream = New ZipOutputStream.jinit_ZipOutputStream(AbFileOutputStream_S.createFromAbFile(zipFile))
            Local streamUtil_l:StreamUtil = StreamUtil_S.getInstance()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local byteArray:Int[] = New Int[16384]
            Local fileInputStream:AbFileInputStream
            Local size:Int = fileBasicArrayList.size()
            Local current:Int = 0
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local file:AbFile = AbFile(fileBasicArrayList.get(i))
                If file.isDirectory() Then
                ElseIf file.isFile() Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.appendint(current)
                    stringBuffer.append(" Creating Zip File Entry: ")
                    stringBuffer.append(file.getPath())
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "create()")
                    Try
                        fileInputStream = AbFileInputStream_S.createFromAbFile(file)
                        outputStream.putNextEntry(New ZipEntry.jinit_ZipEntry(file.getPath()))
                        streamUtil_l.get(fileInputStream, outputStream, byteArray)
                        outputStream.closeEntry()
                        streamUtil_l.close(fileInputStream)
                    Catch e:Exception
                        Self.logUtil_t.putF("Skipping File (Probably Local): " + file.getPath(), Self, "create()")
                    End Try
                End If
                current :+ 1
                    i :+ 1
                Wend
            End If
            streamUtil_l.close(outputStream)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ZipFileUtil_t.EXCEPTION, Self, "create", e)
        End Try
    End Method
    

    Method unzip(path:String, zipFile:AbFile, fileName:String)
        Local buffer:Int[] = New Int[16384]
        Local inputStream:ZipInputStream = Null
        Try
            inputStream = New ZipInputStream.jinit_ZipInputStream(AbFileInputStream_S.createFromAbFile(zipFile))
            Local zipEntry_l:ZipEntry
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local fileUtil_l:FileUtil = FileUtil_S.getInstance()
            #jl2
            While (JR.setO(zipEntry_l, inputStream.getNextEntry())) <> Null
                Local entryName:String = zipEntry_l.getName()
                If zipEntry_l.isDirectory() Then
                Else
                    Local entryFile:AbFile = AbFile_S.createAbFile(path + entryName)
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append("ZipEntry Name: ")
                    stringBuffer.append(entryName)
                    stringBuffer.append(" isFile: ")
                    stringBuffer.appendboolean(entryFile.isFile())
                    stringBuffer.append(" isDirectory: ")
                    stringBuffer.appendboolean(entryFile.isDirectory())
                    stringBuffer.append(" getParent: ")
                    stringBuffer.append(entryFile.getParent())
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "unzip")
                    Local dataOutputStream:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(entryFile)
                    fileUtil_l.write(inputStream, dataOutputStream, buffer)
                End If
                inputStream.closeEntry()
            Wend
        Finally
            StreamUtil_S.getInstance().close(inputStream)
        End Try
    End Method
End Type

Type ZipFileUtil_S
    Global jinst:ZipFileUtil_S
    Field instance:ZipFileUtil

    Function jc:ZipFileUtil_S()
        If jinst = Null Then
            jinst = New ZipFileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ZipFileUtil.jinit_ZipFileUtil()
    End Method
    

    Function getInstance:ZipFileUtil()
        Return ZipFileUtil_S.jc().instance
    End Function
End Type

