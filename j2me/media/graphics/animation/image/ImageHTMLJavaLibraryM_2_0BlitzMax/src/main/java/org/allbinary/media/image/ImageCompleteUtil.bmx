' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image Exception MicroemuPlaynImage CoreImage PreLogUtil CommonStrings TimeDelayHelper

Type ImageCompleteUtil Extends JObject
    Field ISREADY_f:String
    Field COMPLETE_ImageCompleteUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCompleteUtil()
        Self.ISREADY_f = "isReady"
        Self.COMPLETE_ImageCompleteUtil = "Image loading complete for: "
    End Method

    Method jinit_ImageCompleteUtil:ImageCompleteUtil()
        Self.jfields_ImageCompleteUtil()
        Return Self
    End Method
    

    Method waitForImage(image_l:Image, name:String)
    End Method
    

    Method isReady:Int(image_l:Image, name:String, timeDelayHelper_l:TimeDelayHelper)
        Local playnImage_l:MicroemuPlaynImage = MicroemuPlaynImage(image_l)
        Local playnCoreImage:CoreImage = CoreImage(playnImage_l.getImage())
        If (Not playnCoreImage.isReady()) Or ((playnCoreImage.width() + playnCoreImage.height()) <= 0) Then
            Self.handleTimeout(name)
            Return False
        End If
        If (Not image_l.isReady()) Then
            image_l.init(image_l.getImage())
            If (Not image_l.isReady()) Then
                PreLogUtil_S.put("Waiting for Not Ready Image: " + image_l.getName(), Self, Self.ISREADY_f)
            End If
        End If
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        PreLogUtil_S.put(Self.COMPLETE_ImageCompleteUtil + image_l.getName(), Self, commonStrings_l.SUCCESS)
        Return True
    End Method
    

    Method handleTimeout(name:String)
    End Method
    

    Method waitForAll()
    End Method
End Type

Type ImageCompleteUtil_S
    Global jinst:ImageCompleteUtil_S
    Field instance:ImageCompleteUtil

    Function jc:ImageCompleteUtil_S()
        If jinst = Null Then
            jinst = New ImageCompleteUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageCompleteUtil.jinit_ImageCompleteUtil()
    End Method
    

    Function getInstance:ImageCompleteUtil()
        Return ImageCompleteUtil_S.jc().instance
    End Function
End Type

