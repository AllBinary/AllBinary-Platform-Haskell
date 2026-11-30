{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
--  
-- Generated Code Do Not Modify
-- package org.allbinary.animation
module VectorMirrorGenerator where

import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified VectorAnimationUtil -- same package or java.lang
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified BasicGraphicsPipeline -- org.allbinary.graphics.pipeline.BasicGraphicsPipeline
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListS -- org.allbinary.util.BasicArrayListS

default (Int, Int64, Double)

data VectorMirrorGenerator = VectorMirrorGenerator
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , vectorAnimationUtil :: IORef (VectorAnimationUtil.VectorAnimationUtil)
    }

instance JavaNull VectorMirrorGenerator where
    javaNull = javaNullRecord "VectorMirrorGenerator"

instance JavaEquals VectorMirrorGenerator where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq VectorMirrorGenerator where
    (==) = jrecordEquals

instance JavaObjectClass VectorMirrorGenerator where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.animation.VectorMirrorGenerator"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" VectorMirrorGenerator a where
    jfieldOf object = object.logUtil

instance (a ~ (VectorAnimationUtil.VectorAnimationUtil)) => JavaFieldOf.JFieldOf "vectorAnimationUtil" VectorMirrorGenerator a where
    jfieldOf object = object.vectorAnimationUtil

instance_ :: VectorMirrorGenerator
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO VectorMirrorGenerator
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    vectorAnimationUtil <- newIORef javaNull
    let this = VectorMirrorGenerator header_ logUtil vectorAnimationUtil
    jregisterLevel header_ this
    jregisterMethod header_ "getInstance_2_overload1" (\() -> getInstance_j2_overload1_impl this)
    jregisterMethod header_ "getInstance_2_overload2" (\() -> getInstance_j2_overload2_impl this)
    pure this

initFields_ :: VectorMirrorGenerator -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.vectorAnimationUtil =<< (VectorAnimationUtil.getInstance)
    pure ()


getInstance_j0 :: IO (VectorMirrorGenerator)
getInstance_j0 = do
        jpure (VectorMirrorGenerator.instance_)

new_ :: IO VectorMirrorGenerator
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: VectorMirrorGenerator -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


-- Java overloads of getInstance: calls the overload for the types of the arguments
getInstance_j2 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> Int -> IO (JavaObject)
getInstance_j2 this a1 a2
    | jisInstanceOf a1 (javaNull :: JavaArray (JavaArray (JavaArray (Int)))) = fmap jtoObject (getInstance_j2_overload1 this (javaCast a1 :: JavaArray (JavaArray (JavaArray (Int)))) a2)
    | jisInstanceOf a1 (javaNull :: BasicArrayList.BasicArrayList) = fmap jtoObject (getInstance_j2_overload2 this (javaCast a1 :: BasicArrayList.BasicArrayList) a2)
    | otherwise = fmap jtoObject (getInstance_j2_overload2 this (javaCast a1 :: BasicArrayList.BasicArrayList) a2)

getInstance_j2_overload1 :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (JavaArray (Int))) -> Int -> IO (JavaArray (JavaArray (JavaArray (Int))))
getInstance_j2_overload1 object_ a1 a2 = jmethod object_ "getInstance_2_overload1" (\() -> (getInstance_j2_overload1_impl (javaCast object_ :: VectorMirrorGenerator))) () a1 a2

getInstance_j2_overload1_super :: (JavaObjectClass this_) => this_ -> JavaArray (JavaArray (JavaArray (Int))) -> Int -> IO (JavaArray (JavaArray (JavaArray (Int))))
getInstance_j2_overload1_super object_ a1 a2 = (getInstance_j2_overload1_impl (javaCast object_ :: VectorMirrorGenerator)) a1 a2

getInstance_j2_overload1_impl :: VectorMirrorGenerator -> JavaArray (JavaArray (JavaArray (Int))) -> Int -> IO (JavaArray (JavaArray (JavaArray (Int))))
getInstance_j2_overload1_impl this points width = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).gET_INSTANCE) e)
            javaReturn ((jget ((jio (NullUtil.getInstance))).nULL_INT_ARRAY_ARRAY_ARRAY))
            ) $ do
            pointFactory <- (PointFactory.getInstance)
            pointBasicArrayList <- newIORef =<< jpure (javaNull)
            nextPoints <- newIORef =<< jpure (javaNull)
            size2 <- newIORef =<< jpure (0 :: Int)
            size <- jpure ((jlength points))
            pointsBasicArrayList <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListS.new_1 size))
            forM_ [0 .. size - 1] $ \frame -> javaIteration (pure ()) $ do
                jset nextPoints ((jindex points (frame)))
                jset size2 ((jlength (jget nextPoints)))
                assignedValue <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListS.new_1 (jget size2)))
                jset pointBasicArrayList (assignedValue)
                forM_ [0 .. (jget size2) - 1] $ \index -> javaIteration (pure ()) $ do
                    Control.Monad.void (BasicArrayList.add ((jget pointBasicArrayList)) (jio (PointFactory.createXY pointFactory (jindex ((jindex ((jget nextPoints)) (index))) (0)) (jindex ((jindex ((jget nextPoints)) (index))) (1)))))
                Control.Monad.void (BasicArrayList.add pointsBasicArrayList (jget pointBasicArrayList))
            forM_ [0 .. (jlength points) - 1] $ \index -> javaIteration (pure ()) $ do
                Control.Monad.void (BasicArrayList.add pointsBasicArrayList (jio (VectorMirrorGenerator.getInstance_j2_overload2 this (javaCast (jindex ((jget (pointsBasicArrayList).objectArray)) (index)) :: BasicArrayList.BasicArrayList) width)))
            newPoints <- (VectorAnimationUtil.toAnimationArrayFromListOfPointList ((jget (this).vectorAnimationUtil)) pointsBasicArrayList)
            javaReturn (newPoints)


-- throws Exception
getInstance_j2_overload2 :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> IO (BasicArrayList.BasicArrayList)
getInstance_j2_overload2 object_ a1 a2 = jmethod object_ "getInstance_2_overload2" (\() -> (getInstance_j2_overload2_impl (javaCast object_ :: VectorMirrorGenerator))) () a1 a2

getInstance_j2_overload2_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> Int -> IO (BasicArrayList.BasicArrayList)
getInstance_j2_overload2_super object_ a1 a2 = (getInstance_j2_overload2_impl (javaCast object_ :: VectorMirrorGenerator)) a1 a2

getInstance_j2_overload2_impl :: VectorMirrorGenerator -> BasicArrayList.BasicArrayList -> Int -> IO (BasicArrayList.BasicArrayList)
getInstance_j2_overload2_impl this pointBasicArrayList width = do
        graphicsPipe <- (BasicGraphicsPipeline.new_1 pointBasicArrayList)
        Control.Monad.void (BasicGraphicsPipeline.createMatrix graphicsPipe)
        Control.Monad.void (BasicGraphicsPipeline.mirror graphicsPipe width)
        (BasicGraphicsPipeline.getMatrix graphicsPipe)

-- The Java overloads of getInstance by their parameter count
class JArity_VectorMirrorGenerator_getInstance f_ where
    getInstance :: f_
instance (r_ ~ (VectorMirrorGenerator)) => JArity_VectorMirrorGenerator_getInstance (IO r_) where
    getInstance = getInstance_j0
instance (JavaObjectClass this_, JavaObjectClass o1, a2 ~ (Int), r_ ~ (JavaObject)) => JArity_VectorMirrorGenerator_getInstance (this_ -> o1 -> a2 -> IO r_) where
    getInstance = getInstance_j2


