Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A54606A31A
	for <op-tee@archiver.kernel.org>; Tue,  1 Dec 2026 13:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZnsCzQC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6SLPW+b
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id C543845512
	for <op-tee@archiver.kernel.org>; Tue,  1 Dec 2026 13:31:39 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZnsCzQC;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6SLPW+b;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id B647C4388C
	for <op-tee@lists.trustedfirmware.org>; Tue,  1 Dec 2026 13:31:34 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1k8H1301756
	for <op-tee@lists.trustedfirmware.org>; Tue, 1 Dec 2026 13:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=; b=mZnsCzQCd31C/088
	mzU2/tsI6Xx7YS2oXgM1JwKWkfgCFWvndvPzUgKayzVMLVSNKaVb16YcX0hG1Ipl
	mCbgcEekXrSyMbOeIwYX4GBVAaMUWYy/Kz5Arf7r92PCUQoQCXPEu36AzFN28/KU
	LJlWAmtM+VTlpAvPLVZv2hRAWX6gQlaV7EU7xARVdE+yCus59TXiIbAk52BEtcTd
	wHvZvNKc61ff4beTB6CBjSY7rgvkTIpqSOs7TOjJjNJg0DTEYMOhDjfN3YfuvazF
	aK9q7m46V9XrhQO8xGi1V0maM1bfV5JOsumyTnzuYUOS6D7HahFb2Cug7kDDyWLx
	/KeDIQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21msb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 01 Dec 2026 13:31:34 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-86c3a053d9bso159071757b3.0
        for <op-tee@lists.trustedfirmware.org>; Tue, 01 Dec 2026 05:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131894; cv=none;
        d=google.com; s=arc-20260327;
        b=iuZzu+9iRvSgUirZQwlne2UilluB+z5bDNBTUXKVRh2S9I8dqFI+fccSL5pvfyjloh
         HPMo5rOFGL1EvWhQQy6GlOKcu1ENyFYymQ0m/pT65/Wv0GZ70aRMQF+lcggTfDN4YzWR
         8JSm3N6Op3gSWWrb4R7BAw1kOOs52tsYCyimXuOfUpBnmAOA7zBu/UfwP2SYo38Wvr6d
         JgZ5WloggxtHv5jbhnJSkg9jo1OIVwEQVoKPV2a0jlFbVGlHv2m3MJBEo9UWijTMCKmA
         /XD7BsOjsvzn44G7RJM3R74uPuqqEwdSOdSZCxzQY/epg3LKZ0Ws5Uas8SEFqIwVcMOH
         FKvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        fh=Z/oInc8vdnFldWgU9NlujqUhRTmKCB0TtFAweJBtoyg=;
        b=VS9nSuvRJkgYVaaemt/41mjtsFo+zo8p6qEgddpNd86ZmKIQzscOT7MxlG8Enfeea3
         JH8INSSTWvYpyF5TtUviOgvK6jAHdI+0VEFqtuqhTW/H8/p5pTubcbMYyIKTWpEwZWHj
         aBW+AP4XP8VkTwFx6ZYgQCrPbE2SADV1FU4TWWAkXvma1HDUL8koz7xCuA+llMG0JWY6
         p2p0Uz+372qKnL1sakk9AcdrU9PAQklw9w03hOqY2hBlrXDwqp4rwrYchHQ+NiUQjGTs
         q8D0GEIv5JUWo47C/Af2fNClnp0Utu3z4CtjeCuL91TUrCMl/M85FfHEnDAKICWNil99
         2I+A==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131894; x=1796736694; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        b=J6SLPW+b+guWz9TgWj47mEQGGm1onCauJxsCG/o/9uH1T46vjKSX481qsjuBF4RZVA
         tasThPA7XnRV8cw3J3s+ESBCw/RANEu3K/8hvmjYtG/RbqZFtyuOfHFHKPrlb4bqMPju
         +V7xC2672s5wpwDd2PPqU3UF9cA163yj69oYiKQaklkulThY/EZGd2JZKH1B3g9XJX6+
         dLGWoqnR4HAqsAclSi4FnE/tf+Aw5GSc0zbH+QxCDWQ3zfkR6zpzo5Teve3vRoP+tBDh
         zyj/K3fIKJscUGWX1G9n3hcLGSqqeNttmlWRPxS/JPsaLg2V6VtcR+TSAK1lvRtK88jf
         K+gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131894; x=1796736694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjXCcW7CBUkC+HXO6xK8U7kk/IeaWOB2o8aqHSxIgDI=;
        b=WanX1uB4tZAJK3BBQv43Od3ckr6fhcFra5J5nHo6zHbCpmQDt4mqpu8SMSNZTaQVNO
         EbDK/NpXR+99qF//EAXgA3rB+AscS6kKXRdcC7WTQERFiB2YSTqHCcCe/OnIqxLoxT/Q
         wFcu/qnf6RqhBoUNFz72eOwlIFCF0i6CSDvbZOSq1UTnjGa93GQqTxOCUFnFPtvynWgJ
         XGUJsFVyxiaUKTe5qU7YzGJ++0ggnSjm4tzLkWvOi3fG8V5S8ZR5hUUUZ1IPcxJBVAk6
         0P+gSN85I8VLiU2Vk2iQo5xs5I0HI9uN96sq1Xbo9tl6cELK6Rh8hrkg/Qz/JMJZzK/D
         /biQ==
X-Forwarded-Encrypted: i=1; AL+hErG1gNScOrktxYxVhONsrUAqjNWQ0LaOfvVi4TikxcQMSs+5dCoZI5D1k7IF9ynKiad5LoRrBSM=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9GNWHIsi4aydy3SaRRYLhtHv1KaM86ubrII5++R2jpvOZ5nCeG
	bvcyqb1i09UYEZe5AekEImcUqRQsYRC970ca6e4vrleJO0Av/6Dqf+5S8zrmnlrDJfkDpOLp11L
	jtNnGsbNM8TrGFIK2QMc3jUPaUyiNJ1JXU5WKGLTd3wyB3PArn/kZblm+gJHG+yNyRppGoIOI1m
	h7ddC+g0t1Yvdqmo2xDd9SL0e9M1C8CQWEjSYhRMY1ViaD1o4=
X-Gm-Gg: AZFdTZe7zjFysyk29O5in7oA9Bxmep1FdMagL/EWZ6wz4syN8UcQKC8/WHZiTU+Qfhe
	fWsSte11PrpuuqKm5QnNtd15II6MetkJrFs6R38QxrUKjOXbDu3OCIPOJUDptzAmdWL5tEM/q5w
	OhOIQ9jPAAgGsqo59MKSFNvaAWjb73Tw7gGXwbobpQOGCmQcUBQD0qDWzC/3xkp4huxFs0+64Tc
	I/mOrRJE/sBPoXl6ynnEWAZI/NsbtWeGPeO+oKV
X-Received: by 2002:a05:690e:4009:b0:674:1248:2b87 with SMTP id 956f58d0204a3-67df43ce22bmr19163181d50.29.1796131893416;
        Tue, 01 Dec 2026 05:31:33 -0800 (PST)
X-Received: by 2002:a05:690e:4009:b0:674:1248:2b87 with SMTP id
 956f58d0204a3-67df43ce22bmr19163121d50.29.1796131892501; Tue, 01 Dec 2026
 05:31:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261113-tee-shm-dma-sync-v1-1-19d4efdfb4cd@oss.qualcomm.com>
 <CAGgiveWm-xH_SjA5QrBJx6NtQhWyQWMw2FvfSd9SfG-wghpwmw@mail.gmail.com> <awbTs4Ad041c1AjO@sumit-xelite>
In-Reply-To: <awbTs4Ad041c1AjO@sumit-xelite>
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:31:21 +0100
X-Gm-Features: Aa3M54o_UFGhCey4ll9i3ZUBk6js4PPEn_mfikgg-nFXtuI3jobvY4T3thHBcZ8
Message-ID: <CAGgiveU=WWx=1D5qu_1WAD+L3vCp5BGPO8ah1KRExj4pzzsgWA@mail.gmail.com>
Subject: Re: [PATCH] tee: shm: sync DMA memory for the device before it is lent
To: Sumit Garg <sumit.garg@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ecc36 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=6jbKIeu7AAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=BmyAX1HEWeMLoxLZJOwA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: NlzIWDbHIHg5UtxkZ4Np4XxG_1aYgNt1
X-Proofpoint-ORIG-GUID: NlzIWDbHIHg5UtxkZ4Np4XxG_1aYgNt1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXxgTraN72KzLV
 wkP8lR2Xve8Qs2I9jNWICu98gKlpbINNqL/EjtRJ5cSYVSfSy2fiy36RBIkbVS0roMrDb8/IiUf
 +O36zOViItfC7SfkozdhdSdGFTJcV7I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX9j9Iv51pJsOa
 H+mAur3WQnXr2xigmSY2y5mNl90VA63aTyhShA8GHl3GdK/83oc7BESPMuXUPDJ1TAq0HK0K3Xm
 Np45KgE/LQfmMmq21OvpoFl4t0DcUGimFXGadQ7V99IDr1efLuUVSFf/uAlOnNqrFqFVaUqWQaD
 UZ/2aTSUEmtuhhpdqZL+neLPwkdaRIykDWDmdpo8iFox8+YoIRSVop2jQO6emgFh+tksdpatmNL
 drZQv6mQL4WDNPFTbhQiHi/Ilxzs2ZWLnsTBiANwFTj5oyo78zali1HBUfTLL5ysBmnpnIGZMU7
 0YwnATew7U6FySAXqVGzpeOm9GGM/m11mvxYARadXJqBLUevYxkavXBap/yrAkxfWo/7MDKVoWF
 9Am3q5dE9UV0BIO5ZJeE0qG7sXqZk1yCF4lT2CD/6wyBfH7D+gzwfEFPqbmGL5tKhDe1OD4ADjU
 XYOLwbQispb7nQKfr4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.10 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[209.85.128.197:received];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: B647C4388C
X-Spamd-Bar: -------
Message-ID-Hash: HLZV4SEVEXULGAZP56CANUSLMZ45UFE2
X-Message-ID-Hash: HLZV4SEVEXULGAZP56CANUSLMZ45UFE2
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Tyler Baker <tyler.baker@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/HLZV4SEVEXULGAZP56CANUSLMZ45UFE2/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 1:25=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> On Tue, 24 Nov 2026 at 09:52:00 +0100, Jens Wiklander wrote:
> >Hi,
> >
> >On Fri, Nov 13, 2026 at 2:22=E2=80=AFPM Tyler Baker
> ><tyler.baker@oss.qualcomm.com> wrote:
> >>
> >> tee_shm_alloc_dma_mem() returns dma_alloc_pages() memory without the
> >> dma_sync_single_for_device() that the DMA API requires before a device
> >> uses it. dma_alloc_pages() zeroes the pages through the cacheable
> >> linear map, so the zeroes can still be dirty in the cache when the
> >> optee protected memory pool lends the pages and a Secure Data Path TA
> >> writes them through its secure mapping. A later eviction of those
> >> lines overwrites the TA's data.
> >>
> >> On an Eliza EVK with OP-TEE as the FF-A SPMC, a TA decrypts into a
> >> protected buffer, a read of all RAM through /proc/kcore evicts the
> >> lines, and the TA's digest of the buffer no longer matches:
> >>
> >>   frame 0: 0e534d8c..., reference d98ddba1...
> >>
> >> Sync the allocation for the device before returning it.
> >>
> >> Fixes: ab09dd6d9201 ("tee: add tee_shm_alloc_dma_mem()")
> >> Cc: stable@vger.kernel.org
> >> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> >> ---
> >> Vincent's direct-map series [1] cleans the range in
> >> dma_zap_direct_map() before the lend, which also covers this when it
> >> can unmap. It returns -ENODEV without any cache maintenance when there
> >> is no lendable pool and the direct map cannot change (arm64 with
> >> rodata=3Dnoalias or rodata=3Doff), and it is not a stable candidate.
> >>
> >> On a dma-coherent TEE device the sync does nothing. teedev->dev is not
> >> configured from firmware, so it is not coherent today.
> >>
> >> Without the fix the TA's data is lost:
> >>   https://lava.infra.foundries.io/scheduler/job/554467#L2262
> >> With it, the data is intact after the scan and 50 lend rounds:
> >>   https://lava.infra.foundries.io/scheduler/job/563840#L1979
> >>   https://lava.infra.foundries.io/scheduler/job/563840#L2008
> >>
> >> [1] https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@goo=
gle.com/
> >> ---
> >>  drivers/tee/tee_shm.c | 3 +++
> >>  1 file changed, 3 insertions(+)
> >>
> >> diff --git a/drivers/tee/tee_shm.c b/drivers/tee/tee_shm.c
> >> index 5c47a36916c45..70a273a425f88 100644
> >> --- a/drivers/tee/tee_shm.c
> >> +++ b/drivers/tee/tee_shm.c
> >> @@ -297,6 +297,9 @@ struct tee_shm *tee_shm_alloc_dma_mem(struct tee_c=
ontext *ctx,
> >>         if (!page)
> >>                 goto err_put_teedev;
> >>
> >> +       dma_sync_single_for_device(&teedev->dev, dma_addr,
> >> +                                  page_count * PAGE_SIZE, DMA_BIDIREC=
TIONAL);
> >> +
> >>         dma_mem =3D kzalloc_obj(*dma_mem);
> >>         if (!dma_mem)
> >>                 goto err_free_pages;
> >>
> >> ---
> >
> >Looks good. Sumit, do you agree?
>
> Looks like a reasonable fix to me, feel free to add:
>
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

Thanks, I'm picking this up.

Cheers,
Jens
