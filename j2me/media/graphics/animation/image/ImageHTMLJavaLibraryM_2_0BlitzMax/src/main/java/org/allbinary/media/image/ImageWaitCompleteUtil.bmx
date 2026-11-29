' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageCompleteUtil LogUtil TimeDelayHelper Image Exception MicroemuPlaynImage CoreImage GameFeatureImageCacheFactory ABHashtable HashtableUtil PreLogUtil

Type ImageWaitCompleteUtil Extends ImageCompleteUtil
    Field logUtil_t:LogUtil
    Field timeDelayHelper_ImageWaitCompleteUtil_t:TimeDelayHelper
    Field allTimeDelayHelper_ImageWaitCompleteUtil:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageWaitCompleteUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.timeDelayHelper_ImageWaitCompleteUtil_t = New TimeDelayHelper.jinit_TimeDelayHelper(18000)
        Self.allTimeDelayHelper_ImageWaitCompleteUtil = New TimeDelayHelper.jinit_TimeDelayHelper(120000)
    End Method
    

    Method jinit_ImageWaitCompleteUtil:ImageWaitCompleteUtil()
        Self.jinit_ImageCompleteUtil()
        Self.jfields_ImageWaitCompleteUtil()
        Return Self
    End Method
    

    Method waitForImage(image_l:Image, name:String)
        Self.timeDelayHelper_ImageWaitCompleteUtil_t.setStartTimeTNT()
        Self.waitForATime(image_l, name, Self.timeDelayHelper_ImageWaitCompleteUtil_t)
    End Method
    

    Method handleTimeout(name:String)
        If Self.timeDelayHelper_ImageWaitCompleteUtil_t.isTimeTNT() Then
            Throw New Exception.jinit_Exception("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name)
        End If
    End Method
    

    Method waitForATime(image_l:Image, name:String, timeDelayHelper_l:TimeDelayHelper)
        Local playnImage_l:MicroemuPlaynImage = MicroemuPlaynImage(image_l)
        Local playnCoreImage:CoreImage = CoreImage(playnImage_l.getImage())
        #jl1
        While (Not playnCoreImage.isReady()) Or ((playnCoreImage.width() + playnCoreImage.height()) <= 0)
            If timeDelayHelper_l.isTimeTNT() Then
                Throw New Exception.jinit_Exception("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name)
            End If
        Wend
        If (Not image_l.isReady()) Then
            image_l.init(image_l.getImage())
        End If
    End Method
    

    Method waitForAll()
        Self.allTimeDelayHelper_ImageWaitCompleteUtil.setStartTimeTNT()
        Local hashtable:ABHashtable = GameFeatureImageCacheFactory_S.getInstance().getHashtableP()
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable)
        Local size:Int = objectArray.Length
        PreLogUtil_S.put("Image Total: " + String(size), Self, "waitForAll")
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Self.waitForATime(Image(hashtable.get(objectArray[index])), String(objectArray[index]), Self.allTimeDelayHelper_ImageWaitCompleteUtil)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type ImageWaitCompleteUtil_S
    Global jinst:ImageWaitCompleteUtil_S

    Function jc:ImageWaitCompleteUtil_S()
        If jinst = Null Then
            jinst = New ImageWaitCompleteUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

