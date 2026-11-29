' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses AbTransformer LogUtil StreamUtil AbeClientInformationInterface TransformInfoInterface Exception ByteArrayOutputStream AbFileInputStream AbCrypt KeySpecFactory AbKeys LogConfigTypes LogConfigTypeFactory ByteArrayInputStream InputStream BasicUriResolver TransformInfoTemplateData URIResolver StringMaker AbFile PathUtil AbPathData

Type BasicTransformer Extends AbTransformer
    ' logUtil is the field of AbTransformer
    Field streamUtil_BasicTransformer_t:StreamUtil
    Field abeClientInformation_BasicTransformer:AbeClientInformationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTransformer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.streamUtil_BasicTransformer_t = StreamUtil_S.getInstance()
    End Method
    

    Method jinit_BasicTransformer:BasicTransformer(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_AbTransformer(transformInfoInterface_l)
        Self.jfields_BasicTransformer()
        Self.abeClientInformation_BasicTransformer = abeClientInformation
        Self.setTemplateAsInputStream()
        Return Self
    End Method
    

    Method setEncryptedTemplateFileAsInputStream(file:AbFile)
        Local outputStream:ByteArrayOutputStream = Null
        Local inputStream_l:AbFileInputStream = Null
        Try
            outputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            inputStream_l = AbFileInputStream_S.createFromAbFile(file)
            outputStream = ByteArrayOutputStream(Self.streamUtil_BasicTransformer_t.get(inputStream_l, outputStream, New Int[16384]))
            Local abCrypt_l:AbCrypt = New AbCrypt.jinit_AbCrypt(KeySpecFactory_S.jc().DESEDE, AbKeys_S.getInstance().getKey(Self.abeClientInformation_BasicTransformer, file.getAbsolutePath()))
            Local decrypted:Int[] = abCrypt_l.decrypt(outputStream.toByteArray())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Decrypted Template: ~n" + JR.str(JR.newString(decrypted)), Self, "setEncryptedTemplateFileAsInputStream(file)")
            End If
            Self.setInputStream(InputStream(New ByteArrayInputStream.jinit_ByteArrayInputStream(decrypted)))
            Self.setURIResolver(URIResolver(New BasicUriResolver.jinit_BasicUriResolver(TransformInfoTemplateData_S.getInstance().ENCRYPTED_EXTENSION)))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failed to get Encrypted File: ")
                stringBuffer.append(file.getPath())
                stringBuffer.append(" ~nName:")
                stringBuffer.append(file.getName())
                Self.logUtil_t.put(stringBuffer.toString(), Self, "setEncryptedTemplateFileAsInputStream()", e)
            End If
            Throw e
        Finally
            Self.streamUtil_BasicTransformer_t.close(outputStream)
            Self.streamUtil_BasicTransformer_t.close(inputStream_l)
        End Try
    End Method
    

    Method setEncryptedTemplateAsInputStream()
        Local outputStream:ByteArrayOutputStream = Null
        Local inputStream_l:ByteArrayInputStream = Null
        Try
            outputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            inputStream_l = New ByteArrayInputStream.jinit_ByteArrayInputStream(JR.string_getBytes(Self.getTransformInfoInterface().getTemplate()))
            outputStream = ByteArrayOutputStream(Self.streamUtil_BasicTransformer_t.get(inputStream_l, outputStream, New Int[16384]))
            Local abCrypt_l:AbCrypt = New AbCrypt.jinit_AbCrypt(KeySpecFactory_S.jc().DESEDE, AbKeys_S.getInstance().getKey(Self.abeClientInformation_BasicTransformer, Self.getTransformInfoInterface().getName()))
            Local decrypted:Int[] = abCrypt_l.decrypt(outputStream.toByteArray())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Decrypted Template: ~n" + decrypted.toString(), Self, "setEncryptedTemplateAsInputStream()")
            End If
            Self.setInputStream(InputStream(New ByteArrayInputStream.jinit_ByteArrayInputStream(decrypted)))
            Self.setURIResolver(URIResolver(New BasicUriResolver.jinit_BasicUriResolver(TransformInfoTemplateData_S.getInstance().ENCRYPTED_EXTENSION)))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put("Failed to set with template: " + JR.str(Self.getTransformInfoInterface().getTemplateFilePath()), Self, "setEncryptedTemplateFileAsInputStream()", e)
            End If
            Throw e
        Finally
            Self.streamUtil_BasicTransformer_t.close(outputStream)
            Self.streamUtil_BasicTransformer_t.close(inputStream_l)
        End Try
    End Method
    

    Method setTemplateAsInputStream()
        Local inputStream_l:AbFileInputStream = Null
        Local outputStream:ByteArrayOutputStream = Null
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF(Self.getTransformInfoInterface().log(), Self, "setTemplateAsInputStream()")
            End If
            Local transformInfoTemplateData_l:TransformInfoTemplateData = TransformInfoTemplateData_S.getInstance()
            Local pathUtil_l:PathUtil = PathUtil_S.getInstance()
            If Self.getTransformInfoInterface().getTemplateFilePath() <> Null Then
                Local extension:String = pathUtil_l.getExtensionWithAbPath(Self.getTransformInfoInterface().getTemplateFilePath())
                Local filePath:String = pathUtil_l.getWithoutExtensionWithAbPath(Self.getTransformInfoInterface().getTemplateFilePath())
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                    Self.logUtil_t.putF(Self.getTransformInfoInterface().log(), Self, "setTemplateAsInputStream()")
                End If
                If (extension).Compare(transformInfoTemplateData_l.UNCRYPTED_EXTENSION) = 0 Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(filePath)
                    stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
                    stringBuffer.append(transformInfoTemplateData_l.ENCRYPTED_EXTENSION)
                    Local encFile:AbFile = AbFile_S.createAbFile(stringBuffer.toString())
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                        Self.logUtil_t.putF(Self.getTransformInfoInterface().log(), Self, "setTemplateAsInputStream()")
                    End If
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                        stringBuffer = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Encrypted Template File isFile=")
                        stringBuffer.appendboolean(encFile.isFile())
                        stringBuffer.append("~nEncTemplateFilePath: ")
                        stringBuffer.append(encFile.getPath())
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, "setTemplateAsInputStream()")
                    End If
                    If encFile.isFile() Then
                        Self.setEncryptedTemplateFileAsInputStream(encFile)
                        Return
                    Else
                        Local file:AbFile = AbFile_S.createAbFileFromAbPath(Self.getTransformInfoInterface().getTemplateFilePath())
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                            Self.logUtil_t.putF(Self.getTransformInfoInterface().log(), Self, "setTemplateAsInputStream()")
                        End If
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                            Self.logUtil_t.putF("Template File isFile=" + JR.bstr(file.isFile()), Self, "setTemplateAsInputStream()")
                        End If
                        If file.isFile() Then
                            inputStream_l = AbFileInputStream_S.createFromAbFile(file)
                            outputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
                            outputStream = ByteArrayOutputStream(Self.streamUtil_BasicTransformer_t.get(inputStream_l, outputStream, New Int[16384]))
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                                Self.logUtil_t.putF("Template: " + outputStream.toString(), Self, "getTemplateAsInputStream()")
                            End If
                            Self.setInputStream(InputStream(New ByteArrayInputStream.jinit_ByteArrayInputStream(outputStream.toByteArray())))
                            Self.setURIResolver(URIResolver(New BasicUriResolver.jinit_BasicUriResolver(transformInfoTemplateData_l.UNCRYPTED_EXTENSION)))
                            Return
                        End If
                    End If
                ElseIf (extension).Compare(transformInfoTemplateData_l.ENCRYPTED_EXTENSION) = 0 Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append(filePath)
                    stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
                    stringBuffer.append(transformInfoTemplateData_l.ENCRYPTED_EXTENSION)
                    Local file:AbFile = AbFile_S.createAbFile(stringBuffer.toString())
                    If file.isFile() Then
                        Self.setEncryptedTemplateFileAsInputStream(file)
                    End If
                Else
                    Throw New Exception.jinit_Exception("View Template File Type Is Not Recognized: " + JR.str(Self.getTransformInfoInterface().getTemplateFilePath()))
                End If
            Else
                Self.setEncryptedTemplateAsInputStream()
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put("Failed to get Template Data", Self, "setTemplateAsInputStream()", e)
            End If
            Throw e
        Finally
            Self.streamUtil_BasicTransformer_t.close(outputStream)
            Self.streamUtil_BasicTransformer_t.close(inputStream_l)
        End Try
        Throw New Exception.jinit_Exception("Error setTemplateAsInputStream()")
    End Method
End Type

Type BasicTransformer_S
    Global jinst:BasicTransformer_S

    Function jc:BasicTransformer_S()
        If jinst = Null Then
            jinst = New BasicTransformer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

