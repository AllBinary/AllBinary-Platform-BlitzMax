' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings PNGImageWriter AbFileOutputStream StreamUtil AbFile BufferedImage Exception File ImageWriter ImageOutputStream IOException ImageIO Iterator ImageWriteParam IIOImage

Type ImagePersistanceUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImagePersistanceUtil_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImagePersistanceUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImagePersistanceUtil_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_ImagePersistanceUtil:ImagePersistanceUtil()
        Self.jfields_ImagePersistanceUtil()
        Return Self
    End Method
    

    Method saveWithBatik(file_l:AbFile, bufferedImage_l:BufferedImage)
        Local batikPNGImageWriter:PNGImageWriter = New PNGImageWriter.jinit_PNGImageWriter()
        Local fileOutputStream:AbFileOutputStream = AbFileOutputStream_S.createFromAbFile(file_l)
        Try
            batikPNGImageWriter.writeImage(bufferedImage_l, fileOutputStream)
        Finally
            fileOutputStream.flush()
            StreamUtil_S.getInstance().close(fileOutputStream)
        End Try
        Self.logUtil_t.putF("Wrote Image: " + file_l.getAbsolutePath(), Self, Self.commonStrings_ImagePersistanceUtil_t.SAVE)
    End Method
    

    Method saveWithImageIO(filePath:String, bufferedImage_l:BufferedImage)
        Self.saveWithImageIO(New File.jinit_File(filePath), bufferedImage_l)
    End Method
    

    Method saveWithImageIO(file_l:File, bufferedImage_l:BufferedImage)
        Local writer:ImageWriter = Null
        Local ios:ImageOutputStream = Null
        Try
            Local iter:Iterator = ImageIO_S.getImageWritersByFormatName("jpeg")
            If (Not iter.hasNext()) Then
                Self.logUtil_t.putF("Unable to save image to jpeg file type.", Self, Self.commonStrings_ImagePersistanceUtil_t.SAVE)
                Return
            End If
            writer = ImageWriter(iter.next_())
            ios = ImageIO_S.createImageOutputStream(file_l)
            writer.setOutput(ios)
            Local iwp:ImageWriteParam = writer.getDefaultWriteParam()
            iwp.setCompressionMode(ImageWriteParam_S.jc().MODE_EXPLICIT)
            iwp.setCompressionQuality(0.95:Float)
            writer.write(Null, New IIOImage.jinit_IIOImage(bufferedImage_l, Null, Null), iwp)
            Self.logUtil_t.putF("Wrote Image: " + file_l.getAbsolutePath(), Self, Self.commonStrings_ImagePersistanceUtil_t.SAVE)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImagePersistanceUtil_t.EXCEPTION, Self, Self.commonStrings_ImagePersistanceUtil_t.SAVE, e)
        Finally
            Try
                If ios <> Null Then
                    ios.flush()
                    Try
                        If ios <> Null Then
                            Self.logUtil_t.putF(ios.toString(), ios, Self.commonStrings_ImagePersistanceUtil_t.CLOSE)
                            ios.close()
                        End If
                    Catch e:Exception
                        Self.logUtil_t.put(Self.commonStrings_ImagePersistanceUtil_t.EXCEPTION, ios, Self.commonStrings_ImagePersistanceUtil_t.CLOSE, e)
                    End Try
                End If
                If writer <> Null Then
                    writer.dispose()
                End If
            Catch e2:IOException
                Self.logUtil_t.put(Self.commonStrings_ImagePersistanceUtil_t.EXCEPTION, Self, Self.commonStrings_ImagePersistanceUtil_t.SAVE, e2)
            End Try
        End Try
    End Method
End Type

Type ImagePersistanceUtil_S
    Global jinst:ImagePersistanceUtil_S
    Field instance:ImagePersistanceUtil

    Function jc:ImagePersistanceUtil_S()
        If jinst = Null Then
            jinst = New ImagePersistanceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImagePersistanceUtil.jinit_ImagePersistanceUtil()
    End Method
    

    Function getInstance:ImagePersistanceUtil()
        Return ImagePersistanceUtil_S.jc().instance
    End Function
End Type

