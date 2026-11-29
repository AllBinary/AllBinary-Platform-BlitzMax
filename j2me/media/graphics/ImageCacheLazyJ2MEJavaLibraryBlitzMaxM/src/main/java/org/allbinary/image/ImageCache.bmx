' Generated Code Do Not Modify
' package org.allbinary.image
' juses ImageCacheBase TsUtil ConcurrentImageLoadingProcessor BaseImageLoadingProcessor CommonStrings CommonSeps ResourceUtil GameGlobalsFactory GDResources BasicArrayListD BasicArrayList SynchObject Processor ProgressCanvasFactory ProgressCanvas LogUtil J2MEUtil Exception ABToGBUtil AllBinaryGameCanvas Thread LazyImageRotationAnimation Image InputStream ImageFactory NullImage StringMaker StringUtil Memory RuntimeException GDLazyResources

Type ImageCache Extends ImageCacheBase
    Field tsUtil_ImageCache_t:TsUtil
    Field concurrentImageLoadingProcessor_ImageCache:BaseImageLoadingProcessor
    Field commonStrings_t:CommonStrings
    Field commonSeps_t:CommonSeps
    Field resourceUtil_t:ResourceUtil
    Field gameGlobalsFactory_ImageCache_t:GameGlobalsFactory
    Field gdResources_ImageCache_t:GDResources
    Field loadNowList:BasicArrayList
    Field loadSoonList:BasicArrayList
    Field loadList:BasicArrayList
    Field loadAfterList:BasicArrayList
    Field lock_ImageCache:SynchObject
    Field firstTime_ImageCache:Int
    Field totalLoaded_ImageCache:Int
    Field progressEnded_f:Int
    Field hasAnyLazyAnimationFactories:Int
    Field processor_ImageCache_t:Processor
    Field endProcessor_ImageCache:Processor
    Field LOAD_IMAGE_FOR_ANIMATION_ImageCache:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCache()
        Self.tsUtil_ImageCache_t = TsUtil_S.getInstance()
        Self.concurrentImageLoadingProcessor_ImageCache = New ConcurrentImageLoadingProcessor.jinit_ConcurrentImageLoadingProcessor(Self)
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.resourceUtil_t = ResourceUtil_S.getInstance()
        Self.gameGlobalsFactory_ImageCache_t = GameGlobalsFactory_S.getInstance()
        Self.gdResources_ImageCache_t = GDResources_S.getInstance()
        Self.loadNowList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.loadSoonList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.loadList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.loadAfterList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.lock_ImageCache = New SynchObject.jinit_SynchObject()
        Self.firstTime_ImageCache = True
        Self.totalLoaded_ImageCache = 0
        Self.progressEnded_f = False
        Self.hasAnyLazyAnimationFactories = False
        Self.processor_ImageCache_t = New ImageCache_FirstProcessor.jinit_ImageCache_FirstProcessor(Self)
        Self.endProcessor_ImageCache = Processor_S.getInstance()
        Self.LOAD_IMAGE_FOR_ANIMATION_ImageCache = "Load Image Animation"
    End Method
    

    Method jinit_ImageCache:ImageCache()
        Self.jinit_ImageCacheBase()
        Self.jfields_ImageCache()
        Return Self
    End Method
    

    Method firstProcess()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local isHTML:Int = J2MEUtil_S.isHTML()
        If isHTML Then
            Self.processor_ImageCache_t = Processor_S.getInstance()
            Self.endProcessor_ImageCache = New ImageCache_HTMLEndProcessor.jinit_ImageCache_HTMLEndProcessor(Self)
        Else
            Self.processor_ImageCache_t = New ImageCache_NotHTMLProcessor.jinit_ImageCache_NotHTMLProcessor(Self)
            Self.endProcessor_ImageCache = New ImageCache_NotHTMLEndProcessor.jinit_ImageCache_NotHTMLEndProcessor(Self)
            Try
                Self.runTask()
            Catch e:Exception
                logUtil_l.putF(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.END_METHOD_NAME)
            End Try
        End If
    End Method
    

    Method addListener(renderer:Object)
    End Method
    

    Method waitForLoadNow()
        If Self.firstTime_ImageCache Then
            Local abToGBUtil_l:ABToGBUtil = ABToGBUtil_S.getInstance()
            Local abCanvas:AllBinaryGameCanvas = AllBinaryGameCanvas(abToGBUtil_l.abCanvas)
            #jl1
            While (Self.loadNowList.isEmpty() And ((Not abCanvas.isInitialized()) Or (abCanvas.isInitialized() And Self.hasAnyLazyAnimationFactories))) And (Not Self.progressEnded_f)
                Thread_S.sleep(120)
            Wend
            Self.firstTime_ImageCache = False
        End If
    End Method
    

    Method loadImageForAnimation()
        Local lazyImageRotationAnimation_l:LazyImageRotationAnimation = Null
        If 1 Then
            If Self.loadNowList.isEmpty() Then
                Self.endProcessor_ImageCache.process()
                If Self.loadSoonList.isEmpty() Then
                    If Self.loadAfterList.isEmpty() Then
                        If Self.firstTime_ImageCache Then
                        ElseIf Self.gameGlobalsFactory_ImageCache_t.newCanvas Then
                        Else
                            Self.loadNextImage()
                        End If
                        Return
                    Else
                        lazyImageRotationAnimation_l = LazyImageRotationAnimation(Self.loadAfterList.get(0))
                        If Self.loadImageForLazyAnimation(lazyImageRotationAnimation_l) Then
                            Self.loadAfterList.remove(lazyImageRotationAnimation_l)
                        End If
                    End If
                Else
                    lazyImageRotationAnimation_l = LazyImageRotationAnimation(Self.loadSoonList.get(0))
                    If Self.loadImageForLazyAnimation(lazyImageRotationAnimation_l) Then
                        Self.loadSoonList.remove(lazyImageRotationAnimation_l)
                    End If
                End If
                Return
            End If
            lazyImageRotationAnimation_l = LazyImageRotationAnimation(Self.loadNowList.get(0))
        End If
        If Self.loadImageForLazyAnimation(lazyImageRotationAnimation_l) Then
            If 1 Then
                Self.loadNowList.remove(lazyImageRotationAnimation_l)
            End If
            If lazyImageRotationAnimation_l.layoutIndex <> 0 Then
                Local list:BasicArrayList = Self.getAssociated(lazyImageRotationAnimation_l)
                If 1 Then
                    Local size:Int = list.size()
                    If size > 0 Then
                        Self.loadSoonList.addAllList(list)
                    End If
                End If
            End If
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            Local isHTML:Int = J2MEUtil_S.isHTML()
            If Self.loadNowList.isEmpty() And ((Not isHTML) Or Self.firstTime_ImageCache) Then
                progressCanvas_l.endFromInitialLazyLoadingComplete()
            Else
                If (Self.totalLoaded_ImageCache Mod 10) = 0 Then
                    progressCanvas_l.addNormalPortion(1, Self.LOAD_IMAGE_FOR_ANIMATION_ImageCache)
                End If
            End If
        End If
    End Method
    

    Method loadImages()
        #jl2
        While (Not Self.loadList.isEmpty()) Or (Not Self.loadNowList.isEmpty())
            Self.loadImageForAnimations()
            Self.loadNextImage()
        Wend
    End Method
    

    Method loadImageForAnimations()
        #jl3
        While (Not Self.loadNowList.isEmpty())
            Self.loadImageForAnimation()
        Wend
    End Method
    

    Method loadRemainingAnimations()
        #jl4
        While (Not Self.loadAfterList.isEmpty()) Or (Not Self.loadNowList.isEmpty())
            #jl5
            While (Not Self.loadNowList.isEmpty())
                Self.loadImageForAnimation()
            Wend
            Local lazyImageRotationAnimation_l:LazyImageRotationAnimation = Null
            If 1 Then
                If (Not Self.loadAfterList.isEmpty()) Then
                    lazyImageRotationAnimation_l = LazyImageRotationAnimation(Self.loadAfterList.removeAt(0))
                End If
            End If
            If lazyImageRotationAnimation_l <> Null Then
                Self.loadImageForLazyAnimation(lazyImageRotationAnimation_l)
            End If
        Wend
    End Method
    

    Method loadImageForLazyAnimation:Int(lazyImageRotationAnimation_l:LazyImageRotationAnimation)
        Local image_l:Image = lazyImageRotationAnimation_l.animationInterfaceFactoryInterface.getImage()
        If Self.loadImage(image_l) Then
            lazyImageRotationAnimation_l.setRealAnimation()
            Return True
        End If
        Return False
    End Method
    

    Method loadNextImage()
        Local image_l:Image = Null
        If 1 Then
            If Self.loadList.size() = 0 Then
                Return
            End If
            image_l = Image(Self.loadList.removeAt(0))
        End If
        Self.loadImage(image_l)
    End Method
    

    Method loadImage:Int(image_l:Image)
        If image_l.isReady() Then
            Return True
        Else
            If image_l.getImage() <> Null Then
                If image_l.setReady() Then
                    If image_l.isReady() Then
                        Self.totalLoaded_ImageCache :+ 1
                        Return True
                    End If
                End If
            Else
                Local key:String = image_l.getName()
                Local image2:Image = Self.creatImage(key)
                If image2.isReady() Then
                    Self.init(image_l, image2)
                    Return True
                Else
                    image_l.setImage(image2.getImage())
                End If
            End If
        End If
        Return False
    End Method
    

    Method init(image_l:Image, image2:Image)
        image_l.init(image2.getImage())
    End Method
    

    Method creatImage:Image(key:String)
        Local inputStream_l:InputStream = Self.resourceUtil_t.getResourceAsStream(key)
        Local image_l:Image = ImageFactory_S.getInstance().createImageFromInputStream(inputStream_l)
        image_l.setName(key)
        Return image_l
    End Method
    

    Method get:Image(caller:String, width:Int, height:Int)
        Local foundIndex:Int = Self.getIndexWH(width, height)
        Local image_l:Image = Self.getFromAvailable(foundIndex, width, height)
        If image_l = NullImage_S.jc().NULL_IMAGE Then
            Self.volume :+ width * height
            If Self.volume > 32000 Then
                Self.tsUtil_ImageCache_t.gc()
                Self.volume = 0
            End If
            image_l = Self.createImage(caller, width, height)
            If Self.nextIndex > (Self.widths.Length - 1) Then
                If foundIndex = -1 Then
                    foundIndex = Self.nextIndex
                    Self.widths[Self.nextIndex] = width
                    Self.heights[Self.nextIndex] = height
                    Self.nextIndex :+ 1
                End If
                Self.listOfList[foundIndex].add(image_l)
            End If
        End If
        Return image_l
    End Method
    

    Method getWithKey:Image(key:Object)
        Local image_l:Image = Self.getImage(key)
        If image_l = NullImage_S.jc().NULL_IMAGE Then
            Local inputStream_l:InputStream = Null
            Try
                image_l = Self.createImageFromInputStream(key, inputStream_l)
            Catch e:Exception
                Self.logUtil_t.put("Exception: Trying Again After GC", Self, Self.commonStrings_t.GET, e)
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("InputStream: ").append(StringUtil_S.getInstance().toString(inputStream_l)).toString(), Self, Self.commonStrings_t.GET)
                Self.tsUtil_ImageCache_t.gc()
                Self.tsUtil_ImageCache_t.gc()
                Self.logUtil_t.putF(Memory_S.getInfo(), Self, Self.commonStrings_t.GET)
                Thread_S.sleep(100)
                image_l = Self.createImageFromInputStream(key, inputStream_l)
            End Try
            Self.hashtable.put(key, image_l)
        End If
        Return image_l
    End Method
    

    Method getIndex:Int(key:Object)
        Local gdResources_l:GDResources = GDResources_S.getInstance()
        Local resourceStringArray:String[] = gdResources_l.resourceStringArray
        Local size:Int = resourceStringArray.Length
        If 1 Then
            Local index:Int = 0
            #jl6
            While index < size
            If resourceStringArray[index] = key Then
                Return index
            End If
                index :+ 1
            Wend
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("unable to find key: ").append(StringUtil_S.getInstance().toString(key)).toString(), Self, Self.commonStrings_t.RUN)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method createImageFromInputStream:Image(key:Object, inputStream_l:InputStream)
        Local gdLazyResources_l:GDLazyResources = GDLazyResources_S.getInstance()
        Local resourceStringArray:String[] = gdLazyResources_l.requiredResourcesBeforeLoadingArray
        Local size:Int = resourceStringArray.Length
        If 1 Then
            Local index:Int = 0
            #jl7
            While index < size
            If key = resourceStringArray[index] Then
                Return Self.creatImage(String(key))
            End If
                index :+ 1
            Wend
        End If
        Self.runTask()
        Local index:Int = Self.getIndex(key)
        Local width:Int = gdLazyResources_l.imageResourceWidthArray[index]
        Local height:Int = gdLazyResources_l.imageResourceHeightArray[index]
        Local image_l:Image = Self.createImageLater(String(key), width, height)
        If 1 Then
            Self.loadList.add(image_l)
        End If
        Return image_l
    End Method
    

    Method createImageLater:Image(key:String, width:Int, height:Int)
        Return Image_S.createImageLater(key, width, height)
    End Method
    

    Method getAssociated:BasicArrayList(lazyImageRotationAnimation_l:LazyImageRotationAnimation)
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        If 1 Then
            Local lazyImageRotationAnimation2:LazyImageRotationAnimation = Null
            Local size:Int = Self.loadAfterList.size()
            If 1 Then
                Local index:Int = 0
                #jl8
                While index < size
                lazyImageRotationAnimation2 = LazyImageRotationAnimation(Self.loadAfterList.get(index))
                If lazyImageRotationAnimation2.instanceId = lazyImageRotationAnimation_l.instanceId Then
                    list.add(lazyImageRotationAnimation2)
                End If
                    index :+ 1
                Wend
            End If
            Local size2:Int = list.size()
            If 1 Then
                Local index:Int = 0
                #jl9
                While index < size2
                Self.loadAfterList.remove(list.get(index))
                    index :+ 1
                Wend
            End If
        End If
        Return list
    End Method
    

    Method add(lazyImageRotationAnimation_l:LazyImageRotationAnimation)
        If 1 Then
            Self.loadAfterList.add(lazyImageRotationAnimation_l)
        End If
    End Method
    

    Method insertFirst(lazyImageRotationAnimation_l:LazyImageRotationAnimation)
        If Self.loadNowList.contains(lazyImageRotationAnimation_l) Then
        Else
            If 1 Then
                Self.loadNowList.add(lazyImageRotationAnimation_l)
                Self.loadAfterList.remove(lazyImageRotationAnimation_l)
            End If
        End If
        Self.runTask()
    End Method
    

    Method progressEnded()
        Self.progressEnded_f = True
    End Method
    

    Method runTask()
        Self.processor_ImageCache_t.process()
    End Method
    

    Method initProgress()
        If Self.firstTime_ImageCache Then
            Self.firstTime_ImageCache = False
        End If
    End Method
    

    Method isLazy:Int()
        Return True
    End Method
End Type

Type ImageCache_S
    Global jinst:ImageCache_S
    Field NULL_IMAGE_CACHE:ImageCache

    Function jc:ImageCache_S()
        If jinst = Null Then
            jinst = New ImageCache_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_IMAGE_CACHE = New ImageCache.jinit_ImageCache()
    End Method
End Type

Type ImageCache_NotHTMLProcessor Extends Processor
    Field jouter_ImageCache_NotHTMLProcessor:ImageCache

    Method jinit_ImageCache_NotHTMLProcessor:ImageCache_NotHTMLProcessor(jouter:ImageCache)
        Self.jouter_ImageCache_NotHTMLProcessor = jouter
        Self.jinit_Processor()
        Return Self
    End Method
        

        Method process()
            Self.jouter_ImageCache_NotHTMLProcessor.concurrentImageLoadingProcessor_ImageCache.runTask()
        End Method
End Type

Type ImageCache_NotHTMLProcessor_S
    Global jinst:ImageCache_NotHTMLProcessor_S

    Function jc:ImageCache_NotHTMLProcessor_S()
        If jinst = Null Then
            jinst = New ImageCache_NotHTMLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ImageCache_NotHTMLEndProcessor Extends Processor
    Field jouter_ImageCache_NotHTMLEndProcessor:ImageCache

    Method jinit_ImageCache_NotHTMLEndProcessor:ImageCache_NotHTMLEndProcessor(jouter:ImageCache)
        Self.jouter_ImageCache_NotHTMLEndProcessor = jouter
        Self.jinit_Processor()
        Return Self
    End Method
        

        Method process()
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            progressCanvas_l.endIfPaintedSinceStart()
        End Method
End Type

Type ImageCache_NotHTMLEndProcessor_S
    Global jinst:ImageCache_NotHTMLEndProcessor_S

    Function jc:ImageCache_NotHTMLEndProcessor_S()
        If jinst = Null Then
            jinst = New ImageCache_NotHTMLEndProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ImageCache_HTMLEndProcessor Extends Processor
    Field jouter_ImageCache_HTMLEndProcessor:ImageCache

    Method jinit_ImageCache_HTMLEndProcessor:ImageCache_HTMLEndProcessor(jouter:ImageCache)
        Self.jouter_ImageCache_HTMLEndProcessor = jouter
        Self.jinit_Processor()
        Return Self
    End Method
        

        Method process()
            Local size:Int = Self.jouter_ImageCache_HTMLEndProcessor.gdResources_ImageCache_t.currentLayoutRequiredTotal
            If size = 0 Then
                Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
                progressCanvas_l.endIfPaintedSinceStart()
            ElseIf Self.jouter_ImageCache_HTMLEndProcessor.totalLoaded_ImageCache > (size / 12) Then
                Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
                progressCanvas_l.endIfPaintedSinceStart()
                Self.jouter_ImageCache_HTMLEndProcessor.endProcessor_ImageCache = New ImageCache_NotHTMLEndProcessor.jinit_ImageCache_NotHTMLEndProcessor(Self.jouter_ImageCache_HTMLEndProcessor)
            End If
        End Method
End Type

Type ImageCache_HTMLEndProcessor_S
    Global jinst:ImageCache_HTMLEndProcessor_S

    Function jc:ImageCache_HTMLEndProcessor_S()
        If jinst = Null Then
            jinst = New ImageCache_HTMLEndProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type ImageCache_FirstProcessor Extends Processor
    Field jouter_ImageCache_FirstProcessor:ImageCache

    Method jinit_ImageCache_FirstProcessor:ImageCache_FirstProcessor(jouter:ImageCache)
        Self.jouter_ImageCache_FirstProcessor = jouter
        Self.jinit_Processor()
        Return Self
    End Method
        

        Method process()
            Self.jouter_ImageCache_FirstProcessor.firstProcess()
        End Method
End Type

Type ImageCache_FirstProcessor_S
    Global jinst:ImageCache_FirstProcessor_S

    Function jc:ImageCache_FirstProcessor_S()
        If jinst = Null Then
            jinst = New ImageCache_FirstProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

