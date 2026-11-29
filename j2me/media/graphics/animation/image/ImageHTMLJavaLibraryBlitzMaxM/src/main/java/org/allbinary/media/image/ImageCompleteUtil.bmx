' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses TimeDelayHelper Image Exception MicroemuPlaynImage GameFeatureImageCacheFactory Hashtable HashtableUtil PreLogUtil

Type ImageCompleteUtil Extends JObject
    Field timeDelayHelper_ImageCompleteUtil_t:TimeDelayHelper
    Field allTimeDelayHelper_ImageCompleteUtil:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCompleteUtil()
        Self.timeDelayHelper_ImageCompleteUtil_t = New TimeDelayHelper.jinit_TimeDelayHelper(18000)
        Self.allTimeDelayHelper_ImageCompleteUtil = New TimeDelayHelper.jinit_TimeDelayHelper(120000)
    End Method

    Method jinit_ImageCompleteUtil:ImageCompleteUtil()
        Self.jfields_ImageCompleteUtil()
        Return Self
    End Method
    

    Method waitForImage(image_l:Image, name:String)
        Self.timeDelayHelper_ImageCompleteUtil_t.setStartTime()
        Self.waitForATime(image_l, name, Self.timeDelayHelper_ImageCompleteUtil_t)
    End Method
    

    Method isReady:Int(image_l:Image, name:String, timeDelayHelper_l:TimeDelayHelper)
        Local playnImage_l:MicroemuPlaynImage = MicroemuPlaynImage(image_l)
        If (Not playnImage_l.getImage().isReady()) And ((playnImage_l.getImage().width() + playnImage_l.getImage().height()) = 0) Then
            If timeDelayHelper_l.isTime() Then
                Throw New Exception.jinit_Exception("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name)
            End If
            Return False
        End If
        Return True
    End Method
    

    Method waitForATime(image_l:Image, name:String, timeDelayHelper_l:TimeDelayHelper)
        Local playnImage_l:MicroemuPlaynImage = MicroemuPlaynImage(image_l)
        #jl1
        While (Not playnImage_l.getImage().isReady()) And ((playnImage_l.getImage().width() + playnImage_l.getImage().height()) = 0)
            If timeDelayHelper_l.isTime() Then
                Throw New Exception.jinit_Exception("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " + name)
            End If
        Wend
    End Method
    

    Method waitForAll()
        Self.allTimeDelayHelper_ImageCompleteUtil.setStartTime()
        Local hashtable_l:Hashtable = GameFeatureImageCacheFactory_S.getInstance().getHashtable()
        Local objectArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(hashtable_l)
        Local size:Int = objectArray.Length
        PreLogUtil_S.put("Total: " + String(size), Self, "waitForAll")
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Self.waitForATime(Image(hashtable_l.get(objectArray[index])), String(objectArray[index]), Self.allTimeDelayHelper_ImageCompleteUtil)
                index :+ 1
            Wend
        End If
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

