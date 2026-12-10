Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CC8606A31A
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=GpT3Kmqe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gBZntvCW
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 0A66B50360
	for <op-tee@archiver.kernel.org>; Thu, 10 Dec 2026 17:55:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796925352;
	bh=JaqXASK4bUfY/h89Vp0JPvyB2JsteybgDCcf1bp4RaE=;
	h=Date:In-Reply-To:References:Subject:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=GpT3KmqeiJyIvZg2oZRmsuovoYIyGFt7U3raAjZJiyTfTmZST3n4cF3BV6jX5Nc7P
	 2+oIdAh690zDpH3RYxgjHYnW9W8D4Es9C4UD0Z+fFetQE7fgvkr7oik5ltS40g7H6F
	 mqkusDO+m3ey4nQaFOxiqI5AwdMraGRHcv0xQ5KTt+OSh5bDiw2liquuQAhFbDYPLC
	 Q0KHmkjskcf8fuomylzP4bBZiCtXDLMQWO5mT4lOKpA0jx2H87YJiLCkojsC29GLF4
	 IA30tiQXAU50cxTtoai/Xj31AB8i6EHN2u6lbhnsLmW/UpOWFNgNKD9vgQgg3ZaISk
	 mOEaejHH96n0Q==
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 24B6650377
	for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gBZntvCW;
	dkim-atps=neutral
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bb6bac1e84so670195e9.0
        for <op-tee@lists.trustedfirmware.org>; Thu, 10 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925150; x=1797529950; darn=lists.trustedfirmware.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=gBZntvCW1/yB/D5znTGw7YTvVp/K9Z7eAb8GtOgd5cdVbmRZYJzdnSotHDr2UxEy/L
         55lTdDMkRiJuKeuhjvJGAXtwi1TSU5ORLslDb2mF99aNgQLVH2CykSOUdctOh0VnIIrw
         hgRh1lJV1D7BqPtkrY1fWndteO+kibmbZU2SVwmqjt59i39Rb4VMXa5DXyL9Ivnpn2J7
         DiMO7Tzi+x/rMheHrqXUjuEBDn3Lp/K5gGnEhZJRNyANMtrcr+2mGKUMfTIcjmxBKda0
         6QshKWISaSrgJ+0iEe7aNdZJC5tQZqKEvnpm2mQGRa9my21HZLf/7BnvSLbhysmdgNph
         m/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925150; x=1797529950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+YsAu1r25YKMqocjwtoUdKEUfQ3YEMr+mzb3zpQaMs=;
        b=gxva3LWdPVvaweed1UJJupbSpZvtWpGl7Bs0xxFH/yUoLnMfINJxbKDE+lX9TJtOaC
         +i01/ocHqcMwundoVNM6vfb9/6K5Rwq305lHdsmlGe17tJuuRtkRZApHARwrpVPMURaF
         uoTFsqGx7RR5shxiaCokLmcg8z2qriNQpqe179Nm5oPMYUv517Ha/osoQPrJUiGLNssY
         TNDkMckJ+3LXobW/Gzi4r1u+sQPmz1nVTSgbpMRJ5kln4knRqEqMslBgmCB+/Fpf2LmS
         pWhClL57jEz9zsBHxYVUwIOxwsxOQQcsSJn/OLQDs2l/PzaNBdycbjrlPXf71CFyNdlB
         W8nA==
X-Forwarded-Encrypted: i=1; AL+hErGxiiWYynO/586Rmt8hcvUwCJC51pkjpNldXpQuWidj+M2/fA7FwiaVCSGUnHUIJpFX2Zm+iOY=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z/9ZrECpggl4oSM/9lIMEOawCNvV0Fzkn4hBSt/9yqWuvCHCvqI
	TzcgU92Vpvv9Ftht0NIjMoz/BpQ8Dt+96Acvw4wshUbFzAkzM9vkzIkwJbxO9cvPMlHWbIq/xE4
	WHIQMkMsUHQyKsM3xgJFGkw==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc27a0d510mr1891225e9.12.1796925149957;
 Thu, 10 Dec 2026 09:52:29 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:07 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-8-vdonnefort@google.com>
Subject: [PATCH v4 7/9] arm64: Extract non-splitting direct map helpers
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-0.70 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	MV_CASE(0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[google.com,reject];
	FORGED_SENDER(0.30)[vdonnefort@google.com,33eyaawokbnypxihhyzilnaiiafy.wigij-nyyfcmnm.nlomnyxzclgquly.ila@flex--vdonnefort.bounces.google.com];
	R_DKIM_ALLOW(-0.20)[google.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+ip4:209.85.128.0/17:c];
	MIME_GOOD(-0.10)[text/plain];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[25];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[google.com:+];
	RCVD_COUNT_ONE(0.00)[1];
	ASN(0.00)[asn:15169, ipnet:209.85.128.0/17, country:US];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[vdonnefort@google.com,33eyaawokbnypxihhyzilnaiiafy.wigij-nyyfcmnm.nlomnyxzclgquly.ila@flex--vdonnefort.bounces.google.com];
	TO_DN_SOME(0.00)[];
	ALIAS_RESOLVED(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	DWL_DNSWL_BLOCKED(0.00)[google.com:dkim];
	RWL_MAILSPIKE_POSSIBLE(0.00)[209.85.128.72:from];
	TAGGED_RCPT(0.00)[dt];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.128.72:from]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 24B6650377
X-Spamd-Bar: /
Message-ID-Hash: JU3QWZ24TTXOSCLTLJ76CCHWHZEPX3I7
X-Message-ID-Hash: JU3QWZ24TTXOSCLTLJ76CCHWHZEPX3I7
X-MailFrom: 33eYaawoKBnYpXihhYZilnaiiafY.Wigij-nYYfcmnm.nlomnYXZclgqUlY.ila@flex--vdonnefort.bounces.google.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/JU3QWZ24TTXOSCLTLJ76CCHWHZEPX3I7/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Vincent Donnefort via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Vincent Donnefort <vdonnefort@google.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The direct map API set_direct_map_invalid_noflush() and
set_direct_map_default_noflush() are gated with can_set_direct_map().
While can_set_direct_map() is globally false, it is still possible to
set the direct map without the need to split any block mapping for
specific regions marked with MEMBLOCK_PTEMAP.

Add the unchecked __set_direct_map_default_noflush() and
__set_direct_map_invalid_noflush() helpers so it is possible to set the
direct map on MEMBLOCK_PTEMAP regions.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/mm/pageattr.c | 58 +++++++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 7e476caafd5e..07d3dd932459 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -167,8 +167,8 @@ bool __init direct_map_is_ptemap(struct page *page, unsigned long numpages)
 						      NULL, NULL);
 }
 
-static int update_range_prot(unsigned long start, unsigned long size,
-			     pgprot_t set_mask, pgprot_t clear_mask)
+static int __update_range_prot(unsigned long start, unsigned long size,
+			       pgprot_t set_mask, pgprot_t clear_mask)
 {
 	struct page_change_data data;
 	int ret;
@@ -176,10 +176,6 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	data.set_mask = set_mask;
 	data.clear_mask = clear_mask;
 
-	ret = split_kernel_leaf_mapping(start, start + size);
-	if (WARN_ON_ONCE(ret))
-		return ret;
-
 	lazy_mmu_mode_enable();
 
 	/*
@@ -194,6 +190,18 @@ static int update_range_prot(unsigned long start, unsigned long size,
 	return ret;
 }
 
+static int update_range_prot(unsigned long start, unsigned long size,
+			     pgprot_t set_mask, pgprot_t clear_mask)
+{
+	int ret;
+
+	ret = split_kernel_leaf_mapping(start, start + size);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __update_range_prot(start, size, set_mask, clear_mask);
+}
+
 static int __change_memory_common(unsigned long start, unsigned long size,
 				  pgprot_t set_mask, pgprot_t clear_mask)
 {
@@ -316,28 +324,54 @@ int set_memory_valid(unsigned long addr, int numpages, int enable)
 					__pgprot(PTE_PRESENT_VALID_KERNEL));
 }
 
-int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_invalid_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_VALID_KERNEL);
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_INVALID);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_invalid_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_invalid_noflush(page, numpages);
 }
 
-int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+static int __set_direct_map_default_noflush(struct page *page,
+					    unsigned int numpages)
 {
 	pgprot_t set_mask = __pgprot(PTE_PRESENT_VALID_KERNEL | PTE_WRITE);
 	pgprot_t clear_mask = __pgprot(PTE_PRESENT_INVALID | PTE_RDONLY);
 
+	return __update_range_prot((unsigned long)page_address(page),
+				   PAGE_SIZE * numpages, set_mask, clear_mask);
+}
+
+int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
+{
+	unsigned long start = (unsigned long)page_address(page);
+	int ret;
+
 	if (!can_set_direct_map())
 		return 0;
 
-	return update_range_prot((unsigned long)page_address(page),
-				 PAGE_SIZE * numpages, set_mask, clear_mask);
+	ret = split_kernel_leaf_mapping(start, start + PAGE_SIZE * numpages);
+	if (WARN_ON_ONCE(ret))
+		return ret;
+
+	return __set_direct_map_default_noflush(page, numpages);
 }
 
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
-- 
2.56.1.987.g2ec0ab4260-goog

