' Generated Code Do Not Modify
' package org.allbinary.logic.visual.media
' juses MediaData

Type MediaDataFactory Extends JObject
    Field AVI:MediaData
    Field BMP:MediaData
    Field CEL:MediaData
    Field FITS:MediaData
    Field FLI:MediaData
    Field GBR:MediaData
    Field GIF:MediaData
    Field GIH:MediaData
    Field JPG:MediaData
    Field PIX:MediaData
    Field PNG:MediaData
    Field PNM:MediaData
    Field PSD:MediaData
    Field PSP:MediaData
    Field PS:MediaData
    Field SGI:MediaData
    Field SWF:MediaData
    Field TGA:MediaData
    Field TIFF:MediaData
    Field WMF:MediaData

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MediaDataFactory()
        Self.AVI = New MediaData.jinit_MediaData("avi")
        Self.BMP = New MediaData.jinit_MediaData("bmp")
        Self.CEL = New MediaData.jinit_MediaData("cel")
        Self.FITS = New MediaData.jinit_MediaData("fits")
        Self.FLI = New MediaData.jinit_MediaData("fli")
        Self.GBR = New MediaData.jinit_MediaData("gbr")
        Self.GIF = New MediaData.jinit_MediaData("gif")
        Self.GIH = New MediaData.jinit_MediaData("gih")
        Self.JPG = New MediaData.jinit_MediaData("jpg")
        Self.PIX = New MediaData.jinit_MediaData("pix")
        Self.PNG = New MediaData.jinit_MediaData("png")
        Self.PNM = New MediaData.jinit_MediaData("pnm")
        Self.PSD = New MediaData.jinit_MediaData("psd")
        Self.PSP = New MediaData.jinit_MediaData("psp")
        Self.PS = New MediaData.jinit_MediaData("ps")
        Self.SGI = New MediaData.jinit_MediaData("SGI")
        Self.SWF = New MediaData.jinit_MediaData("swf")
        Self.TGA = New MediaData.jinit_MediaData("tga")
        Self.TIFF = New MediaData.jinit_MediaData("tiff")
        Self.WMF = New MediaData.jinit_MediaData("wmf")
    End Method

    Method jinit_MediaDataFactory:MediaDataFactory()
        Self.jfields_MediaDataFactory()
        Return Self
    End Method
End Type

Type MediaDataFactory_S
    Global jinst:MediaDataFactory_S
    Field instance:MediaDataFactory

    Function jc:MediaDataFactory_S()
        If jinst = Null Then
            jinst = New MediaDataFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MediaDataFactory.jinit_MediaDataFactory()
    End Method
    

    Function getInstance:MediaDataFactory()
        Return MediaDataFactory_S.jc().instance
    End Function
End Type

